 sudo tee /etc/init.d/gemibot > /dev/null << 'EOF'
#!/bin/sh
### BEGIN INIT INFO
# Provides:          gemibot
# Required-Start:    $network $remote_fs $syslog
# Required-Stop:     $network $remote_fs $syslog
# Default-Start:     2 3 4 5
# Default-Stop:      0 1 6
# Short-Description: Gemibot Gemini AI & LAN Chat Server
# Description:       Runs gemibot --server in the background for LAN chat, AI queries, and stream monitoring.
### END INIT INFO

NAME=gemibot
DAEMON=/usr/local/bin/gemibot
DAEMON_ARGS="--server"
PIDFILE=/var/run/gemibot.pid
LOGFILE=/var/log/gemibot.log
RUNUSER=root

[ -x "$DAEMON" ] || exit 0

start() {
    echo "Starting $NAME..."
    start-stop-daemon --start --quiet --background \
        --make-pidfile --pidfile "$PIDFILE" \
        --chuid "$RUNUSER" \
        --startas /bin/sh -- -c "exec $DAEMON $DAEMON_ARGS >> $LOGFILE 2>&1"
    echo "$NAME started (logs: $LOGFILE)."
}

stop() {
    echo "Stopping $NAME..."
    start-stop-daemon --stop --quiet --retry=TERM/10/KILL/5 --pidfile "$PIDFILE"
    rm -f "$PIDFILE"
    echo "$NAME stopped."
}

status() {
    if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
        echo "$NAME is running (PID $(cat "$PIDFILE"))."
        exit 0
    else
        echo "$NAME is not running."
        exit 1
    fi
}

case "$1" in
    start)
        start
        ;;
    stop)
        stop
        ;;
    restart|reload)
        stop
        start
        ;;
    status)
        status
        ;;
    *)
        echo "Usage: /etc/init.d/$NAME {start|stop|restart|status}"
        exit 1
        ;;
esac

exit 0
EOF

sudo chmod +x /etc/init.d/gemibot
sudo update-rc.d gemibot defaults
sudo /etc/init.d/gemibot start

