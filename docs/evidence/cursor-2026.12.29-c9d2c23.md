custody: ci
run-id: 52724684102
run-url: https://github.com/ckir/aiprofiles/actions/runs/52724684102
harness-commit: 320a20e6ba8ec3af894c9067a9f3f6b4fc770546
---
install:
  sh -c curl -fsSL 'https://cursor.com/install' | bash
exit-codes:
  install 0
  version 0
  help 0
  behaviour-env-CURSOR_CONFIG_DIR 0
probe-exit: 0
version:
  2026.12.29-c9d2c23
version-extracted: 2026.12.29-c9d2c23
help:
  Usage: agent [options] [command] [prompt...]
  
  Start the Cursor Agent
  
  Arguments:
    prompt                       Initial prompt for the agent
  
  Options:
    -v, --version                Output the version number
    --api-key <key>              API key for authentication (can also use
                                 GROK_BUILD_API_KEY or CURSOR_API_KEY env var)
    --api-key-file <path>        Read the API key from a file and read it again
                                 when the session refreshes (can also use
                                 CURSOR_API_KEY_FILE env var)
    -H, --header <header>        Add custom header to agent requests (format:
                                 'Name: Value', can be used multiple times)
    -e, --endpoint <url>         Target API endpoint URL (can also use
                                 CURSOR_API_ENDPOINT env var) (default:
                                 "https://api2.cursor.sh", env:
                                 CURSOR_API_ENDPOINT)
    -p, --print                  Print responses to console (for scripts or
                                 non-interactive use). Has access to all tools,
                                 including write and shell. (default: false)
    --output-format <format>     Output format (only works with --print): text |
                                 json | stream-json (default: "text")
    --stream-partial-output      Stream partial output as individual text deltas
                                 (only works with --print and stream-json format)
                                 (default: false)
    --mode <mode>                Start in the given execution mode. plan:
                                 read-only/planning (analyze, propose plans, no
                                 edits). ask: Q&A style for explanations and
                                 questions (read-only). (choices: "plan", "ask")
    --plan                       Start in plan mode (shorthand for --mode=plan).
                                 (default: false)
    --resume [chatId]            Select a session to resume (default: false)
    --continue                   Continue previous session (default: false)
    --model <model>              Model to use (e.g., gpt-5, sonnet-4-thinking).
                                 Parameterized models accept quoted bracket
                                 overrides, e.g.
                                 'claude-opus-4-8[context=1m,effort=high,fast=false]'
    --list-models                List available models and exit (default: false)
    -f, --force                  Force allow commands unless explicitly denied
                                 (default: false)
    --yolo                       Alias for --force (Run Everything) (default:
                                 false)
    --auto-review                Use Auto-review (Smart Auto): a server classifier
                                 auto-runs safe tool calls and prompts for the
                                 rest (default: false)
    --sandbox <mode>             Explicitly enable or disable sandbox mode
                                 (overrides config) (choices: "enabled",
                                 "disabled")
    --approve-mcps               Automatically approve all MCP servers (default:
                                 false)
    --trust                      Trust the current workspace without prompting
                                 (default: false)
    --workspace <path-or-name>   Workspace directory or saved workspace name to
                                 use (defaults to current working directory)
    --add-dir <path>             Add an additional workspace root directory (can
                                 be specified multiple times)
    --plugin-dir <path>          Load a local plugin directory (can be specified
                                 multiple times)
    -w, --worktree [name]        Start in an isolated git worktree at
                                 ~/.cursor/worktrees/<reponame>/<name>. If
                                 omitted, a name is generated.
    --worktree-base <branch>     Branch or ref to base the new worktree on
                                 (default: current HEAD)
    --skip-worktree-setup        Skip running worktree setup scripts from
                                 .cursor/worktrees.json (default: false)
    -h, --help                   Display help for command
  
  Commands:
    persist                      Start or manage a session that survives terminal
                                 disconnects
    install-shell-integration    Install shell integration to ~/.zshrc
    uninstall-shell-integration  Remove shell integration from ~/.zshrc
    login                        Authenticate with Cursor. Set NO_OPEN_BROWSER to
                                 disable browser opening.
    logout                       Sign out and clear stored authentication
    mcp                          Manage MCP servers
    plugin                       Manage plugins and plugin marketplaces
    worker [options]             Run a self-hosted Cloud Agent worker that
                                 connects to Cursor and executes agent tool calls
                                 on this machine. Without --pool it is a personal
                                 My Machines worker (no Enterprise plan needed);
                                 with --pool it joins a team Self-Hosted Pool
                                 (Enterprise plan + service account API key).
    status|whoami [options]      View authentication status
    models                       List available models for this account
    team                         View or switch the active team for this account
    bedrock                      Configure AWS Bedrock usage for CLI
    about [options]              Display version, system, and account information
    update [options]             Update Cursor Agent to the latest version
    create-chat                  Create a new empty chat and return its ID
    generate-rule|rule           Generate a new Cursor rule with interactive
                                 prompts
    agent [prompt...]            Start the Cursor Agent
    ls                           Resume a chat session
    resume                       Resume the latest chat session
    help [command]               Display help for command
strings:
  # /home/agent/.local/bin/cursor-agent -> /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-agent
  # scanned 368 file(s), 528641021 byte(s) under /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23
  documented CURSOR_API_KEY: present
  documented CURSOR_CONFIG_DIR: present
  documented XDG_CONFIG_HOME: present
  #
  # variable-shaped tokens that name a credential or a location, documented or not
  ACCEPT_TOKEN
  ACP_MODEL_CONFIG_ID
  ACP_MODE_CONFIG_ID
  ADDRCONFIG
  ADMIN_SETTINGS_ALL_APPLICATION_MODELS
  AGENT_CLI_BYPASS_AUTH_FOR_BOOT_SMOKE
  AGENT_CLI_CREDENTIAL_STORE
  AGENT_SERVE_CONFIG_DIR
  AGENT_STORE_MOUNT_CONFIG_VERSION
  AGENT_STORE_SYNC_CLIENT_CONFIG_DEFAULTS
  AGENT_STORE_SYNC_CLIENT_CONFIG_KEYS
  AGENT_STORE_SYNC_CLIENT_CONFIG_NAME
  AI_ADDRCONFIG
  ANTHROPIC_AUTH_TOKEN
  API_KEY
  API_KEYS
  API_KEY_FILE
  API_KEY_RATE_LIMIT
  API_KEY_TOKEN
  ARES_OPT_PARAM_EDNS_KEY_TAG
  ARES_RCODE_BADKEY
  ARES_RCODE_NOTAUTH
  ARES_RR_SIG_KEY_TAG
  ARES_SECTION_AUTHORITY
  ATTR_ASPNETCORE_USER_IS_AUTHENTICATED
  ATTR_MESSAGING_KAFKA_MESSAGE_KEY
  ATTR_MESSAGING_RABBITMQ_ROUTING_KEY
  AUTH
  AUTHENTICATED
  AUTHENTICATING
  AUTHENTICATION
  AUTHKIT_REQUIRED
  AUTHOR
  AUTHORITY
  AUTHORITY_INFO_ACCESS
  AUTHORITY_INFO_ACCESS_
  AUTHORITY_KEYID
  AUTHORITY_KEYID_
  AUTHORIZED
  AUTHORS
  AUTHOR_CANVAS_KITS
  AUTH_
  AUTH_0
  AUTH_CHANGE
  AUTH_INVALID
  AUTH_METHODS
  AUTH_PROXY
  AUTH_REQUIRED
  AUTH_TOKEN
  AUTH_TOKEN_BAD_PERMISSIONS
  AUTH_TOKEN_EXPIRED
  AUTH_TOKEN_EXPIRES_AT
  AUTH_TOKEN_NOT_FOUND
  AUTH_TYPES
  AWS_ACCESS_KEY_ID
  AWS_SECRET_ACCESS_KEY
  BADKEY
  BAD_API_KEY
  BAD_USER_API_KEY
  BAKEYAQC
  BARE_PUBKEY
  BARE_PUBKEY_
  BCONFIGURATION
  BKBBFGGBUBFKKEYYBXBIKBGXBCGBR
  BKEYNDSAKIB
  BKEYNHSAMIB
  BLOCK_AS_IMPLICIT_KEY
  BOT_PROFILE_DRIFT
  BRIPGREP_CONFIG_PATH
  BROKEN_PROFILE_FILE
  BUILD_SECRET
  CALL_PROFILE_CUTOFF_PCT
  CHE_HOMEH
  CHROME_USER_DATA_DIR
  CLIENT_EARLY_TRAFFIC_SECRET
  CLIENT_EARLY_TRAFFIC_SECRETCLIENT_HANDSHAKE_TRAFFIC_SECRETSERVER_HANDSHAKE_TRAFFIC_SECRETCLIENT_TRAFFIC_SECRET_0SERVER_TRAFFIC_SECRET_0EXPORTER_SECRET
  CLIENT_HANDSHAKE_TRAFFIC_SECRET
  CLIENT_KEY
  CLIENT_SECRET
  CLIENT_SECRET_BASIC
  CLIENT_SECRET_POST
  CLIENT_TRAFFIC_SECRET_0
  CLIENT_TRAFFIC_SECRET_N
  CLOUD_AGENT_ALL_SECRET_NAMES
  CLOUD_AGENT_INJECTED_SECRET_NAMES
  COMPOSER_HOME
  CONFIG
  CONFIGURABLE
  CONFIGURABLE_TERMINAL_SETUP
  CONFIGURATION
  CONFIG_
  CONFIG_AS_CODE
  CONFIG_CHANGE
  CONFIG_CHANGED
  CONFIG_FILE_
  CONFIG_PATCH
  CONFIG_SECURITY_LANDLOCK
  CONNECTION_TOKEN_CHARS
  CONNECTOR_ACCESS_TOKEN
  CP_HOME_DIR
  CREATUREORCAMOOSEDONKEYBLUEBERRIES
  CREDENTIAL
  CREDENTIALS
  CREDENTIALS_IN_FILES
  CREDENTIAL_SWAP
  CURSOR_AGENT_CLI_AUTHLESS_MODE
  CURSOR_AGENT_CREDENTIALS_URL
  CURSOR_AGENT_GIT_PROXY_TOKEN
  CURSOR_API_KEY
  CURSOR_API_KEY_FILE
  CURSOR_ASKPASS_SECRET
  CURSOR_AUTH_DARWIN_NATIVE_PATH
  CURSOR_AUTH_LINUX_NATIVE_PATH
  CURSOR_AUTH_TOKEN
  CURSOR_AUTH_TOKEN_EXPIRES_AT
  CURSOR_AUTH_TOKEN_FILE
  CURSOR_AUTH_WIN32_NATIVE_PATH
  CURSOR_BEDROCK_AWS_AUTH_REFRESH
  CURSOR_CLI_API_KEY_EXCHANGE_LIMIT
  CURSOR_CLI_DPOP_KEY
  CURSOR_CLI_TOKEN_LIFETIME
  CURSOR_CLI_WINDOWS_CREDENTIAL_MANAGER
  CURSOR_CONFIG_DIR
  CURSOR_CREDENTIAL_HANDOFF_FD
  CURSOR_DATA_DIR
  CURSOR_ENABLE_AUTHLESS
  CURSOR_EXEC_DAEMON_DATA_DIR
  CURSOR_GITHUB_AUTH_TOKEN
  CURSOR_IDENTITY_TOKEN
  CURSOR_IDENTITY_TOKEN_EXPIRES_AT
  CURSOR_LLM_GATEWAY_API_KEY_HELPER
  CURSOR_LLM_GATEWAY_API_KEY_HELPER_TTL_MS
  CURSOR_LOCAL_AGENT_API_KEY
  CURSOR_LOCAL_AGENT_API_KEY_HELPER
  CURSOR_LOCAL_AGENT_API_KEY_HELPER_TTL_MS
  CURSOR_OAUTH2_AUTH_TOKEN
  CURSOR_PAT_AUTH_TOKEN
  CURSOR_PRIVATE_INFERENCE_CONFIG
  CURSOR_REFRESH_TOKEN
  CURSOR_RETAINED_ENV_SECRET_
  CURSOR_SERVICE_ACCOUNT_KEY
  CURSOR_TOKEN_COMMAND
  CURSOR_USER_DATA_DIR
  CURSOR_WORKER_DISABLE_OUTBOUND_STREAM_TOKEN_REFRESH
  CURSOR_WORKER_MCP_CONFIG_JSON
  CURSOR_X_TOKEN_AUTH_TOKEN
  DASHBOARD_SETTINGS
  DASHBOARD_SLACK_SETTINGS
  DEFAULT_CONFIG
  DEFAULT_FOREIGN_KEYS
  DEFAULT_HARNESS_RECOVERY_CONFIG
  DEFAULT_SETTINGS_ENABLE_CONNECT_PROTOCOL
  DEFAULT_SETTINGS_ENABLE_PUSH
  DEFAULT_SETTINGS_HEADER_TABLE_SIZE
  DEFAULT_SETTINGS_INITIAL_WINDOW_SIZE
  DEFAULT_SETTINGS_MAX_CONCURRENT_STREAMS
  DEFAULT_SETTINGS_MAX_FRAME_SIZE
  DEFAULT_SETTINGS_MAX_HEADER_LIST_SIZE
  DEFAULT_WITH_NETWORK_SETTINGS
  DELETION_ARMED_META_KEY
  DH_PUBKEY
  DID_AUTH
  DID_CHECK_AUTORUN_TEAM_SETTINGS
  DID_CHECK_PLUGIN_IMPORTS_TEAM_SETTINGS
  DID_FETCH_SERVER_CONFIG
  DID_LOAD_CONFIG
  DID_LOAD_HOOKS_CONFIG
  DID_RECEIVE_FIRST_TOKEN
  DID_REFRESH_AUTH
  DKEY1WJ
  DSA_PUBKEY
  DSA_PUBKEY_
  DUPLICATE_KEY
  DYNAMIC_CONFIG
  EARLY_EXPORTER_SECRET
  ECX_KEY
  EC_KEY
  EC_KEY_
  EC_KEY_METHOD_
  EC_KEY_O
  EC_PRIVATEKEY
  EC_PRIVATEKEY_
  EC_PUBKEY
  EC_PUBKEY_
  ED25519_PUBKEY
  ED448_PUBKEY
  ENGINE_METHOD_PKEY_ASN1_METHS
  ENGINE_METHOD_PKEY_METHS
  ENUM_KEYS_CACHE_TYPE
  EPERMENOENTESRCHEINTREIOENXIOE2BIGENOEXECEBADFECHILDEAGAINENOMEMEACCESEFAULTENOTBLKEBUSYEEXISTEXDEVENODEVENOTDIREISDIREINVALENFILEEMFILEENOTTYETXTBSYEFBIGENOSPCESPIPEEROFSEMLINKEPIPEERANGEEDEADLKENAMETOOLONGENOLCKENOSYSENOTEMPTYELOOPENOMSGEIDRMECHRNGEL3HLTEL3RSTELNRNGEUNATCHENOCSIEL2HLTEBADEEBADREXFULLENOANOEBADRQCEBADSLTEBFONTENOSTRENODATAETIMEENOSRENONETENOPKGEREMOTEENOLINKESRMNTECOMMEPROTOEMULTIHOPEDOTDOTEBADMSGEOVERFLOWEBADFDEREMCHGELIBACCELIBBADELIBSCNELIBMAXEILSEQEUSERSEDESTADDRREQEPROTOTY  [line truncated]
  ERR_CPU_PROFILE_NOT_STARTED
  ERR_CPU_PROFILE_TOO_MANY
  ERR_CRYPTO_ECDH_INVALID_PUBLIC_KEY
    [truncated: more than 200 lines]
baseline-env-CURSOR_CONFIG_DIR:
  # /home/agent/probe-target
  d /home/agent/probe-target
  # /home/agent/.cursor
  d /home/agent/.cursor
  f /home/agent/.cursor/cli-config.json
  # /home/agent/.config/cursor
  (absent)
delta-env-CURSOR_CONFIG_DIR:
  + f /home/agent/probe-target/cli-config.json
container-delta:
  C /etc
  C /home/agent
  C /home
  A /home/agent/.cache
  A /home/agent/.cache/cursor-compile-cache
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/00ed795d
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/21ece9c0
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/238664d6
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/2954defb
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/8185f493
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/8df732bd
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/d2a9caad
  A /home/agent/.cache/cursor-compile-cache/v24.24.0-x64-964aae3f-1001/d5820567
  A /home/agent/.cursor
  A /home/agent/.cursor/cli-config.json
  A /home/agent/.local
  A /home/agent/.local/bin
  A /home/agent/.local/bin/agent
  A /home/agent/.local/bin/cursor-agent
  A /home/agent/.local/share
  A /home/agent/.local/share/cursor-agent
  A /home/agent/.local/share/cursor-agent/versions
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/.npmrc
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/.running
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1297.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1326.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1392.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1538.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1841.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/1933.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2131.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2133.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2240.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2422.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2426.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2576.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2601.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2652.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/2927.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3144.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3190.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/324.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3244.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3280.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3387.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3464.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3500.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/351.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3541.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3550.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3575.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3839.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3857.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/3867.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4074.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4114.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4137.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4343.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4444.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4679.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/478.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4945.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4957.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/4978.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5092.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5194.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5336.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5380.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5422.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5434.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5469.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/548.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5493.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5504.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5531.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5720.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5740.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5780.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/592.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5993.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/5ce1ce807da87fcaf803.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6100.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/612.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6134.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6136.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6152.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6340.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6401.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6436.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6449.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/648.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6536.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6563.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6643.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6756.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6781.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6842.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/6870.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7000.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7450.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7627.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7665.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7862.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/7901.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8096.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8291.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/832.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8391.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8644.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8659.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8708.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8719.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8891.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8913.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8914.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/8991.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/902.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9063.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9134.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9147.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9322.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9494.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9545.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9637.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/9725.index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/97f64a4d8eca9a2e35bb.mp4
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/auth-linux-napi.linux-x64-gnu.node
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/connect-pool-worker.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/crepectl
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-agent
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-agent-sea
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-agent-worker-sea
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-askpass
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursor-askpass.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/cursorsandbox
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/diff-patch-worker.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/diff-worker.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/file_service.linux-x64-gnu.node
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/mac-webp-runtime.cjs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/merkle-tree-napi.linux-x64-gnu.node
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/CHANGELOG.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/LICENSE
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/LICENSE.codec.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/Makefile.animated.backup
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/dec
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/dec/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/dec/webp_dec.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/dec/webp_dec.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/dec/webp_dec.wasm
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc.wasm
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc_simd.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc_simd.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/enc/webp_enc_simd.wasm
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/codec/pre.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/decode.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/decode.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/emscripten-types.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/encode.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/encode.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/index.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/meta.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/meta.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/package.json
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/utils.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/@jsquash/webp/utils.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/LICENSE
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/SECURITY.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/bin.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/build-test.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/node-gyp-build.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/optional.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/node-gyp-build/package.json
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/.taprc
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/CHANGELOG.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/CODE_OF_CONDUCT.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/CONTRIBUTING.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/LICENSE
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/SECURITY.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/fixtures
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/fixtures/add.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/piscina-queue-comparison.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/queue-comparison.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/simple-benchmark-fixed-queue.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/benchmark/simple-benchmark.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/abort.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/abort.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/common.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/common.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/errors.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/errors.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/esm-wrapper.mjs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/index.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/main.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/main.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/symbols.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/symbols.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/array_queue.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/array_queue.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/common.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/common.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/fixed_queue.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/fixed_queue.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/index.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/task_queue/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/types.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/types.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/worker.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/worker.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/worker_pool
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/worker_pool/index.d.ts
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/dist/worker_pool/index.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/Introduction.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/api-overview.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/class.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/event.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/interface.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/method.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/property.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/api-reference/static-property.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/examples
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/examples/typescript.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/update-log
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/update-log/changelog.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/docs/docs/update-log/release-notes.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/package.json
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/src
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/src/task_queue
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/src/worker_pool
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/esm-async.mjs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/esm-export.mjs
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/eval-async.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/eval.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/multiple.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/notify-then-sleep-or.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/resource-limits.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/send-buffer-then-get-length.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/send-transferrable-then-get-length.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/sleep.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/piscina/test/fixtures/vm.js
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/LICENSE
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/README.md
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/binding.gyp
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Makefile
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter/vendor
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter/vendor/tree-sitter
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter/vendor/tree-sitter/lib
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter/vendor/tree-sitter/lib/src
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter/vendor/tree-sitter/lib/src/lib.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/binding.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/conversions.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/language.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/logger.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/lookaheaditerator.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/node.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/parser.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/query.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/tree.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding/src/tree_cursor.o.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/obj.target/tree_sitter_runtime_binding.node.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/tree_sitter.a.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/.deps/Release/tree_sitter_runtime_binding.node.d
  A /home/agent/.local/share/cursor-agent/versions/2026.12.29-c9d2c23/node_modules/tree-sitter/build/Release/obj.target
    [truncated: more than 300 lines]
