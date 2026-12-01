# Gemini-CLI-bot
a  command line program that act that interacts with Gemini AI  that can monitor computer logs ,  do automatic repairs  and provide information to a user or uses as it also as   either an interactive chat box or  multiple client chat box via server mode

simply  run make to compile in linux

will work on Linux, Apple, Windows  and openwrt
 Image of server mode and client  running side by side 

 ![Project Screenshot] (https://github.com/krywenko/Gemini-CLI-bot/blob/main/Screenshot_20261201_075705.png)
```
Gemibot - Gemini Interactions API CLI, Multi-User LAN Chat & Stream Monitor

CLI SWITCHES:
  gemibot "<prompt>"                 Send a single direct query (also reads piped stdin)
  gemibot -i | --chat                Start local 2-window interactive chat
  gemibot --server                   Start multi-user TCP chat, AI & stream server
  gemibot --client                   Connect to server (2-window split chat)
  gemibot --client "<msg>"           Send one-shot query, @user DM, or /command to server
  --host <IP>                        Override server bind/target IP (default: 127.0.0.1)
  --port <N>                         Override server TCP port (default: 8765)
  -u, --user <ID>                    Set username for chat, @mentions & private threads
  --private                          Start client in isolated per-user conversation thread
  --silent                           Start client with [Stream AI] alerts muted
  --no-tui                           Disable 2-window split screen (use plain scrolling)
  -h, --help                         Show this reference guide

INTERACTIVE COMMANDS:
  @<user> <msg>                      Send direct message to <user> only (bypasses AI)
  @all <msg>                         Broadcast message to all connected users
  /users | /who                      List currently connected users and IPs
  /Private                           Switch to your separate per-user AI thread
  /Global                            Switch back to the shared room AI thread
  /silent                            Toggle muting background [Stream AI] alerts
  /memory                            View contents of persistent memory.txt
  /remember <fact>                   Append <fact> to memory.txt
  /exec <script> [args]              Run script in exec_dir (or system binary if enabled)
  /clear | /reset                    Summarize Global chat to memory.txt & reset thread
  /help                              Show interactive command summary
  /exit | /quit                      Exit chat (or Ctrl+D)

TWO-WINDOW INPUT KEYS:
  Enter                              Send message (all lines in the 5-line box)
  Alt+Enter or Ctrl+J                Insert a new line inside the 5-line input box

CONFIG.INI KEYS ([Gemini]):
  api_key, model, url, api_revision, system_instruction, host, port, user_id,
  memory_file, auto_summarize (1/0), exec_dir, exec_mode (sandbox/system),
  max_exec_steps, watch_files (comma-separated), watch_interval_ms, watch_silent (1/0),
  watch_prompt, connect_timeout, timeout, max_retries, retry_delay_ms
```
