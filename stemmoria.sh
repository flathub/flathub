#!/bin/sh
export LD_LIBRARY_PATH="/app/extra/stemmoria/jre/lib:/app/extra/stemmoria/jre/lib/jli:${LD_LIBRARY_PATH:-}"
exec /app/extra/stemmoria/Stemmoria "$@"
