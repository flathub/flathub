"""Exercise the installed worker, its model files and both FFmpeg tools."""
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
import uuid


def start_command(prefix, tmp):
    rate = {"num": 24, "den": 1}
    color = {
        "primaries": "bt709", "transfer": "bt709", "matrix": "bt709",
        "range": "limited", "bitDepth": 8, "inferred": False,
    }
    return {
        "cmd": "start", "protocol": 3, "job": str(uuid.uuid4()), "duty": 1.0,
        "start": {"segment": 0, "firstFrame": 0},
        "plan": {
            "ffmpeg": str(prefix / "bin/ffmpeg"),
            "segmentDir": str(tmp),
            "totalFrames": 3, "segmentFrames": 96,
            "decode": {
                "input": str(tmp / "source.mp4"), "streamIndex": 0,
                "hw": {"api": "none"}, "conformRate": rate, "seekBaseS": 0,
                "width": 64, "height": 48, "frameFormat": "rgb24", "color": color,
            },
            "engine": {
                "modelsDir": str(prefix / "lib/FrameScale AI/models"),
                "backend": "ncnn", "tile": 64, "frameFormat": "rgb24",
                "inWidth": 64, "inHeight": 48, "outWidth": 128, "outHeight": 96,
                "sceneCuts": [],
                "stages": [{"kind": "upscale", "scale": 2,
                            "model": {"id": "realesr-animevideov3"}}],
            },
            "encode": {
                "encoder": "libx265", "pixFmt": "yuv420p10le",
                "args": ["-preset", "ultrafast", "-x265-params", "pools=2"],
                "width": 128, "height": 96, "rate": rate,
                "color": {**color, "bitDepth": 10}, "hdr": "notApplicable",
            },
        },
    }


def render(prefix, tmp):
    tools = prefix / "bin"
    subprocess.run([
        tools / "ffmpeg", "-v", "error", "-f", "lavfi", "-i", "testsrc2=s=64x48:r=24",
        "-frames:v", "3", "-c:v", "libx264", tmp / "source.mp4",
    ], check=True, timeout=30)

    # The worker treats EOF on stdin as a supervisor crash. Keep it open
    # until the final event and isolate the process group from the builder.
    with (tempfile.TemporaryFile(mode="w+") as log,
          subprocess.Popen(
              [tools / "fs-worker"], stdin=subprocess.PIPE, stdout=log,
              text=True, start_new_session=True, env={**os.environ, "FS_ENGINE": "ncnn"},
          ) as worker):
        try:
            print(json.dumps(start_command(prefix, tmp)), file=worker.stdin, flush=True)
            status = worker.wait(timeout=120)
            log.seek(0)
            events = [json.loads(line) for line in log]
        except BaseException:
            if worker.poll() is None:
                os.killpg(worker.pid, signal.SIGKILL)
            raise
    for event in events:
        if event["event"] in ("ready", "finished", "error", "warning"):
            print(event, flush=True)
    ready = any(e["event"] == "ready" and e["backend"] == "ncnn" for e in events)
    finished = any(e["event"] == "finished" and e["framesIn"] == e["framesOut"] == 3
                   for e in events)
    if status or not ready or not finished or any(e["event"] == "error" for e in events):
        raise RuntimeError(f"Render failed (exit {status}): {events!r}")
    output = subprocess.check_output([
        tools / "ffprobe", "-v", "error", "-select_streams", "v:0", "-count_frames",
        "-show_entries", "stream=codec_name,width,height,pix_fmt,nb_read_frames",
        "-of", "json", tmp / "seg_00000.mkv",
    ], timeout=30)
    video = json.loads(output)["streams"][0]
    expected = {"codec_name": "hevc", "width": 128, "height": 96,
                "pix_fmt": "yuv420p10le", "nb_read_frames": "3"}
    if any(video.get(k) != v for k, v in expected.items()):
        raise RuntimeError(f"Unexpected output: {video!r}")
    print("Verified", video)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="framescale test ") as workdir:
        render(Path(sys.argv[1] if len(sys.argv) > 1 else "/app").resolve(), Path(workdir))
