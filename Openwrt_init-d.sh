 
cat << 'EOF' > /etc/init.d/gemibot
#!/bin/sh /etc/rc.common

START=99
STOP=10
USE_PROCD=1

PROG=/usr/bin/gemibot
CONF=/etc/gemibot/config.ini

start_service() {
	[ -x "$PROG" ] || return 1

	procd_open_instance
	procd_set_param command "$PROG" --server
	procd_set_param file "$CONF"
	procd_set_param respawn 3600 5 5
	procd_set_param stdout 1
	procd_set_param stderr 1
	procd_close_instance
}

service_triggers() {
	procd_add_reload_trigger "gemibot"
}

reload_service() {
	stop
	start
}
EOF

chmod +x /etc/init.d/gemibot
/etc/init.d/gemibot enable
/etc/init.d/gemibot start
