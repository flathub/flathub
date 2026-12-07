#!/bin/sh
mkdir -p "$XDG_DATA_HOME"
cd "$XDG_DATA_HOME"
exec /app/jre/bin/java -Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -jar /app/share/lsj-wms/LSJ_WMS.jar "$@"
