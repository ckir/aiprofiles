custody: ci
run-id: 49457167905
run-url: https://github.com/ckir/aiprofiles/actions/runs/49457167905
harness-commit: 0c4810806d08d99ee98258de19e0de78d0139bce
---
install:
  npm install --global @opencode/cli
exit-codes:
  install 0
  version 0
  help 0
  behaviour-env-OPENCODE_CONFIG_DIR 0
  service-stop-dir 0
  behaviour-envfile-OPENCODE_CONFIG 0
  service-stop-file 0
probe-exit: 0
version:
  opencode v2.5.1
version-extracted: v2.5.1
help:
  DESCRIPTION
    OpenCode command line interface
  
  USAGE
    opencode <subcommand> [flags] [<directory>]
  
  ARGUMENTS
    directory string    Directory to start OpenCode in (optional)
  
  FLAGS
    --standalone            Run with a private server instead of the background service
    --server string         Connect to a server URL instead of the background service
    --auto                  Auto-approve permissions that are not explicitly denied
    --continue, -c          Continue the last session
    --session, -s string    Session ID to continue, or to create if it does not exist
    --prompt, -p string     Prompt to use
  
  GLOBAL FLAGS
    --help, -h                                                          Show help information
    --version, -v                                                       Show version information
    --wizard                                                            Start wizard mode for a command
    --completions <bash|zsh|fish|powershell|sh|pwsh>                    Print shell completion script (choices: bash, zsh, fish, powershell, sh, pwsh)
    --log-level <all|trace|debug|info|warn|warning|error|fatal|none>    Sets the minimum log level (choices: all, trace, debug, info, warn, warning, error, fatal, none)
    --print-logs                                                        Print logs to stderr (server logs require --standalone)
  
  SUBCOMMANDS
    upgrade, update    Upgrade OpenCode to the latest or a specific version
    uninstall          Uninstall OpenCode, keeping session data, configuration, and state
    acp                Start an Agent Client Protocol server
    api                Make a request to the running server
    debug              Debugging and troubleshooting tools
    auth               manage integrations and credentials
    mcp                Manage MCP (Model Context Protocol) servers
    plugin             Manage plugins
    models             List all available models
    stats              Show shareable usage statistics
    mini               Start the minimal interactive interface
    run                Run OpenCode with a message
    session            Manage sessions
    service            Manage the background server
    reload             Reload configuration
    machine            Manage remote machines
    pair               Print one-time links to connect a browser or app
    serve              Start the v2 API and web server
strings:
  # /home/agent/.local/bin/opencode2 -> /home/agent/.local/lib/node_modules/@opencode/cli/bin/opencode.exe
  # scanned 11 file(s), 1369278514 byte(s) under /home/agent/.local/lib/node_modules/@opencode/cli
  documented ANTHROPIC_API_KEY: present
  documented OPENAI_API_KEY: present
  documented OPENCODE_CONFIG_DIR: present
  documented OPENCODE_CONFIG: present
  documented XDG_DATA_HOME: present
  #
  # variable-shaped tokens that name a credential or a location, documented or not
  ABORT_ERRERR_ACCESS_DENIEDERR_AMBIGUOUS_ARGUMENTERR_ARG_NOT_ITERABLEERR_ASSERTIONERR_ASYNC_CALLBACKERR_ASYNC_TYPEERR_BODY_ALREADY_USEDERR_BORINGSSLERR_BROTLI_INVALID_PARAMERR_BUFFER_OUT_OF_BOUNDSERR_BUFFER_TOO_LARGEERR_CHILD_PROCESS_IPC_REQUIREDERR_CHILD_PROCESS_STDIO_MAXBUFFERERR_CLOSED_MESSAGE_PORTERR_CONSOLE_WRITABLE_STREAMERR_CONSTRUCT_CALL_INVALIDERR_CONSTRUCT_CALL_REQUIREDERR_CRYPTO_CUSTOM_ENGINE_NOT_SUPPORTEDERR_CRYPTO_ECDH_INVALID_FORMATERR_CRYPTO_ECDH_INVALID_PUBLIC_KEYERR_CRYPTO_HASH_F  [line truncated]
  ACCESS_KEY_ID
  ACKACK_FREQUENCYCRYPTODATA_BLOCKEDHANDSHAKE_DONEIMMEDIATE_ACKMAX_PATH_IDMAX_STREAM_DATAMAX_STREAMS_UNINEW_CONNECTION_IDNEW_TOKENPATHS_BLOCKEDPATH_ABANDONPATH_STATUS_AVAILABLEPATH_STATUS_BACKUPPATH_CHALLENGEPATH_CIDS_BLOCKEDPATH_NEW_CONNECTION_IDPATH_RESPONSEPATH_RETIRE_CONNECTION_IDRESET_STREAMRETIRE_CONNECTION_IDSTREAM_DATA_BLOCKEDSTREAMS_BLOCKED_BIDISTREAMS_BLOCKED_UNISTOP_SENDINGSTREAMADD_ADDRESSREACH_OUTREMOVE_ADDRESSC
  ACOKEY
  ACTIONS_ID_TOKEN_REQUEST_TOKEN
  ACTIONS_ID_TOKEN_REQUEST_URL
  ADDRCONFIG
  AES_KEY_SETUP_FAILED
  AFTER_DOCTYPE_PUBLIC_KEYWORD
  AFTER_DOCTYPE_SYSTEM_KEYWORD
  AGENT_PROXY_AUTH_TOKEN
  AICORE_SERVICE_KEY
  AI_GATEWAY_API_KEY
  ALIAS_KEYS
  ALIBABA_API_KEY
  ALLUSERSPROFILE
  ANDROID_HOME
  ANTHROPIC_API_KEY
  ANTHROPIC_AUTH_TOKEN
  ANTHROPIC_AWS_API_KEY
  ANTHROPIC_CONFIG_DIR
  ANTHROPIC_FOUNDRY_API_KEY
  ANTHROPIC_FOUNDRY_AUTH_TOKEN
  ANTHROPIC_IDENTITY_TOKEN
  ANTHROPIC_IDENTITY_TOKEN_FILE
  ANTHROPIC_PROFILE
  ANY_KEY__
  API_KEY_URL
  API_KEY_WITH_CREDENTIALS
  ARK_API_KEY
  AUTH
  AUTHCODE_EXPIRED
  AUTHORITY
  AUTHORITY1
  AUTHORITY_INFO_ACCESS
  AUTHORITY_KEYID
  AUTHORIZED
  AUTHORS
  AUTH_HEADER
  AVDISCARD_NONKEY
  AWS_ACCESS_KEY_ID
  AWS_ACCESS_KEY_IDS3_SECRET_ACCESS_KEYAWS_SECRET_ACCESS_KEYS3_REGIONAWS_REGIONS3_ENDPOINTAWS_ENDPOINTS3_BUCKETAWS_BUCKETAWS_SESSION_TOKEN
  AWS_AUTH_SCHEME_PREFERENCE
  AWS_BEARER_TOKEN_
  AWS_BEARER_TOKEN_BEDROCK
  AWS_BEARER_TOKEN_BEDROCKA
  AWS_CONFIG_FILE
  AWS_CONTAINER_AUTHORIZATION_TOKEN
  AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE
  AWS_CONTAINER_CREDENTIALS_FULL_URI
  AWS_CONTAINER_CREDENTIALS_RELATIVE_URI
  AWS_CREDENTIAL_EXPIRATION
  AWS_CREDENTIAL_SCOPE
  AWS_IGNORE_CONFIGURED_ENDPOINT_URLS
  AWS_PROFILE
  AWS_SECRET_ACCESS_KEY
  AWS_SESSION_TOKEN
  AWS_SHARED_CREDENTIALS_FILE
  AWS_WEB_IDENTITY_TOKEN_FILE
  AZURE_API_KEY
  AZURE_COGNITIVE_SERVICES_API_KEY
  AZURE_OPENAI_API_KEY
  B38_14THREAD_RNG_KEY27___
  B5_6DNSKEYN
  B6_8IPSECKEYN
  BABEL_SHOW_CONFIG_FOR
  BAD_KEY_LENGTH
  BAD_PASSWORD_READ
  BAD_SRTP_PROTECTION_PROFILE_LIST
  BAD_TOKEN
  BASETEN_API_KEY
  BCONFIGURATION
  BRIPGREP_CONFIG_PATH
  BROWSERSLIST_CONFIG
  BUILDER_KEYS
  BUN_CONFIG_DISABLE_
  BUN_CONFIG_DISABLE_COPY_FILE_RANGE
  BUN_CONFIG_DNS_TIME_TO_LIVE_SECONDS
  BUN_CONFIG_HTTP_IDLE_TIMEOUT
  BUN_CONFIG_HTTP_RETRY_BACKOFF
  BUN_CONFIG_MAX_HTTP_REQUESTS
  BUN_CONFIG_MAX_HTTP_REQUESTSBUN_CONFIG_MAX_HTTP_REQUESTS
  BUN_CONFIG_SKIP_INSTALL_PACKAGES
  BUN_CONFIG_TOKEN
  BUN_CONFIG_VERBOSE_FETCH
  BUN_CONFIG_WS_CLOSE_TIMEOUT
  BUN_CONFIG_WS_HANDSHAKE_TIMEOUT
  BUN_CONFIG_YARN_LOCKFILEBUN_CONFIG_HTTP_RETRY_COUNTBUN_CONFIG_SKIP_SAVE_LOCKFILEBUN_CONFIG_SKIP_LOAD_LOCKFILEBUN_CONFIG_NO_VERIFY
  BUN_FEATURE_FLAG_DISABLE_ADDRCONFIG
  BUN_GC_TIMER_INTERVALBUN_CONFIG_WS_CLOSE_TIMEOUTBUN_CONFIG_HTTP_IDLE_TIMEOUTBUN_INOTIFY_COALESCE_INTERVALBUN_INSTALL_STREAMING_MIN_SIZEBUN_CONFIG_WS_HANDSHAKE_TIMEOUTBUN_CONFIG_DNS_TIME_TO_LIVE_SECONDSBUN_GC_RUNS_UNTIL_SKIP_RELEASE_ACCESSBUN_INSTALL_STREAMING_DRAIN_THRESHOLDBUN_DEBUG_TEST_CHECK_PROGRESS_DELAY_MSCOLUMNS
  BUN_MANIFEST_CACHEBUN_INSTALL_GLOBAL_STOREBUN_INSTALL_PROGRESSBUN_CONFIG_REGISTRYNPM_CONFIG_REGISTRY
  BUN_WORKER_MESSAGING_KEY
  BUN_WORKER_PARENT_PORT_KEY
  BUN_WORKER_STDIO_KEY
  BYTEPLUS_API_KEY
  BZMPOPCONFIGF
  CANNOT_HAVE_BOTH_PRIVKEY_AND_METHOD
  CANNOT_RECOVER_MULTI_PRIME_KEY
  CANT_CHECK_DH_KEY
  CCR_AGENT_PROXY_TOKEN_FILE_DESCRIPTOR
  CCR_SESSION_PROFILE
  CEREBRAS_API_KEY
  CERTIFICATE_AND_PRIVATE_KEY_MISMATCH
  CERTIFICATE_CONFIGURATION_ENV_VARIABLE
  CERTIFICATE_HAS_NO_KEYID
  CF_AIG_TOKEN
  CLAUDE_AI_AUTHORIZE_URL
  CLAUDE_BG_AUTH_SNAPSHOT_PATH
  CLAUDE_BG_CLAIM_AUTH
  CLAUDE_BG_PTY_AUTH
  CLAUDE_BG_RV_AUTH
  CLAUDE_BG_SOCKET_TOKENS_PATH
  CLAUDE_BRIDGE_OAUTH_TOKEN
  CLAUDE_CHROME_TAB_GROUP_KEY
  CLAUDE_CODE_AGENT_PROXY_GIT_CONFIG
  CLAUDE_CODE_API_KEY_FILE_DESCRIPTOR
  CLAUDE_CODE_API_KEY_HELPER_TTL_MS
  CLAUDE_CODE_ARTIFACTS_API_TOKEN
  CLAUDE_CODE_AUTH_FAIL_EXIT_MS
  CLAUDE_CODE_BRIDGE_CHILD_MACHINE_SETTINGS
  CLAUDE_CODE_CLIENT_KEY
  CLAUDE_CODE_CLIENT_KEY_PASSPHRASE
  CLAUDE_CODE_CONFIG_PROBE
  CLAUDE_CODE_CONFIG_WATCH_EVENTS
  CLAUDE_CODE_CUSTOM_OAUTH_URL
  CLAUDE_CODE_DESIGN_OAUTH_CLIENT_ID
  CLAUDE_CODE_DISABLE_AUTH_REFRESH_LOCK
  CLAUDE_CODE_ENABLE_PROXY_AUTH_HELPER
  CLAUDE_CODE_ENABLE_TOKEN_USAGE_ATTACHMENT
  CLAUDE_CODE_FILE_READ_MAX_OUTPUT_TOKENS
  CLAUDE_CODE_GATEWAY_TOKEN_FILE_DESCRIPTOR
  CLAUDE_CODE_HFI_BEARER_TOKEN
  CLAUDE_CODE_HIDE_SETTINGS_HINT
  CLAUDE_CODE_HOME_SEED_HOLD_TIMEOUT_MS
  CLAUDE_CODE_HOME_SEED_VERDICT_TIMEOUT_MS
  CLAUDE_CODE_HOST_AUTH_ENV_VAR
  CLAUDE_CODE_HOST_AUTH_REFRESH_TIMEOUT_MS
  CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS
  CLAUDE_CODE_IDLE_TOKEN_THRESHOLD
  CLAUDE_CODE_MANAGED_CONFIG_PREFETCH
  CLAUDE_CODE_MANAGED_SETTINGS_PATH
  CLAUDE_CODE_MAX_CONTEXT_TOKENS
  CLAUDE_CODE_MAX_OUTPUT_TOKENS
  CLAUDE_CODE_MCP_SERVE_AUTH_TOKEN
  CLAUDE_CODE_MEMORY_API_TOKEN
  CLAUDE_CODE_MOCK_REMOTE_SETTINGS
  CLAUDE_CODE_OAUTH_401_WAIT_MS
  CLAUDE_CODE_OAUTH_CLIENT_ID
  CLAUDE_CODE_OAUTH_REFRESH_TOKEN
  CLAUDE_CODE_OAUTH_SCOPES
  CLAUDE_CODE_OAUTH_TOKEN
  CLAUDE_CODE_OAUTH_TOKEN_FILE_DESCRIPTOR
  CLAUDE_CODE_POST_TURN_MEMORY_CONFIG
  CLAUDE_CODE_PROFILE_STARTUP
  CLAUDE_CODE_PROXY_AUTH_HELPER_TTL_MS
  CLAUDE_CODE_RELAUNCH_HOME_TRUST
  CLAUDE_CODE_REMOTE_MCP_CONFIG
  CLAUDE_CODE_REMOTE_SETTINGS_PATH
  CLAUDE_CODE_REMOTE_SETTINGS_POLL_MS
  CLAUDE_CODE_RESTRICT_PERSONAL_CONFIG
  CLAUDE_CODE_RESUME_TOKEN_THRESHOLD
  CLAUDE_CODE_SDK_HAS_HOST_AUTH_REFRESH
  CLAUDE_CODE_SDK_HAS_OAUTH_REFRESH
  CLAUDE_CODE_SESSION_ACCESS_TOKEN
  CLAUDE_CODE_SKIP_ANTHROPIC_AWS_AUTH
  CLAUDE_CODE_SKIP_ANTHROPIC_GOOGLE_CLOUD_AUTH
  CLAUDE_CODE_SKIP_BEDROCK_AUTH
  CLAUDE_CODE_SKIP_FOUNDRY_AUTH
  CLAUDE_CODE_SKIP_MANTLE_AUTH
  CLAUDE_CODE_SKIP_VERTEX_AUTH
  CLAUDE_CODE_SLACK_TAG_TOKEN
  CLAUDE_CODE_SUBAGENT_CONFIG_WARNING
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER_AFTER_USER_TURN
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER_BUDGET
  CLAUDE_CODE_WEBSOCKET_AUTH_FILE_DESCRIPTOR
  CLAUDE_CODE_WORKFLOW_SIZE_WARNING_TOKENS
  CLAUDE_CONFIG_DIR
  CLAUDE_LOCAL_OAUTH_API_BASE
  CLAUDE_LOCAL_OAUTH_APPS_BASE
  CLAUDE_LOCAL_OAUTH_CONSOLE_BASE
  CLAUDE_SECURESTORAGE_CONFIG_DIR
  CLAUDE_SESSION_INGRESS_TOKEN_FILE
  CLAUDE_TRUSTED_DEVICE_TOKEN
  CLIENT_AUTH_HEADER
  CLIENT_EARLY_TRAFFIC_SECRET
  CLIENT_EARLY_TRAFFIC_SECRETCLIENT_HANDSHAKE_TRAFFIC_SECRETSERVER_HANDSHAKE_TRAFFIC_SECRETCLIENT_TRAFFIC_SECRET_0SERVER_TRAFFIC_SECRET_0EXPORTER_SECRET
  CLIENT_HANDSHAKE_TRAFFIC_SECRET
  CLIENT_HTTP_AUTHENTICATION
  CLIENT_TRAFFIC_SECRET_0
  CLOUDFLARE_API_KEY
    [truncated: more than 200 lines]
baseline-env-OPENCODE_CONFIG_DIR:
  # /home/agent/probe-target
  d /home/agent/probe-target
  # /home/agent/.config/opencode
  d /home/agent/.config/opencode
  # /home/agent/.local/share/opencode
  d /home/agent/.local/share/opencode
  d /home/agent/.local/share/opencode/log
  d /home/agent/.local/share/opencode/repos
  f /home/agent/.local/share/opencode/log/opencode.log
  # /home/agent/.local/state/opencode
  d /home/agent/.local/state/opencode
delta-env-OPENCODE_CONFIG_DIR:
  + f /home/agent/.local/share/opencode/opencode.db
  + f /home/agent/.local/share/opencode/opencode.db-shm
  + f /home/agent/.local/share/opencode/opencode.db-wal
  + f /home/agent/.local/state/opencode/service.json
  + f /home/agent/probe-target/service.json
baseline-envfile-OPENCODE_CONFIG:
  # /home/agent/probe-target
  d /home/agent/probe-target
  f /home/agent/probe-target/opencode.json
  # /home/agent/.config/opencode
  d /home/agent/.config/opencode
  # /home/agent/.local/share/opencode
  d /home/agent/.local/share/opencode
  d /home/agent/.local/share/opencode/log
  d /home/agent/.local/share/opencode/repos
  f /home/agent/.local/share/opencode/log/opencode.log
  # /home/agent/.local/state/opencode
  d /home/agent/.local/state/opencode
delta-envfile-OPENCODE_CONFIG:
  + f /home/agent/.config/opencode/service.json
  + f /home/agent/.local/share/opencode/opencode.db
  + f /home/agent/.local/share/opencode/opencode.db-shm
  + f /home/agent/.local/share/opencode/opencode.db-wal
  + f /home/agent/.local/state/opencode/service.json
container-delta:
  C /etc
  C /home/agent
  C /home
  A /home/agent/.cache
  A /home/agent/.cache/opencode
  A /home/agent/.cache/opencode/bin
  A /home/agent/.config
  A /home/agent/.config/opencode
  A /home/agent/.config/opencode/service.json
  A /home/agent/.local
  A /home/agent/.local/bin
  A /home/agent/.local/bin/opencode
  A /home/agent/.local/bin/opencode2
  A /home/agent/.local/lib
  A /home/agent/.local/lib/node_modules
  A /home/agent/.local/lib/node_modules/@opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli
  A /home/agent/.local/lib/node_modules/@opencode/cli/bin
  A /home/agent/.local/lib/node_modules/@opencode/cli/bin/opencode.exe
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64/bin
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64/bin/opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64/package.json
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline/bin
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline/bin/opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline/package.json
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline-musl
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline-musl/bin
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline-musl/bin/opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-baseline-musl/package.json
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-musl
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-musl/bin
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-musl/bin/opencode
  A /home/agent/.local/lib/node_modules/@opencode/cli/node_modules/@opencode/cli-linux-x64-musl/package.json
  A /home/agent/.local/lib/node_modules/@opencode/cli/package.json
  A /home/agent/.local/lib/node_modules/@opencode/cli/postinstall.mjs
  A /home/agent/.local/share
  A /home/agent/.local/share/opencode
  A /home/agent/.local/share/opencode/log
  A /home/agent/.local/share/opencode/log/opencode.log
  A /home/agent/.local/share/opencode/opencode.db
  A /home/agent/.local/share/opencode/repos
  A /home/agent/.local/state
  A /home/agent/.local/state/opencode
  A /home/agent/.npm
  A /home/agent/.npm/_cacache
  A /home/agent/.npm/_cacache/content-v2
  A /home/agent/.npm/_cacache/content-v2/sha512
  A /home/agent/.npm/_cacache/content-v2/sha512/01
  A /home/agent/.npm/_cacache/content-v2/sha512/01/9b
  A /home/agent/.npm/_cacache/content-v2/sha512/01/9b/931db4f69325199de41feeecefe4c29078016cdd49ba307acf3b4cf07ef1e3ac52768766bba323b17e65659a11d6af74614d14a8ce986c972d1b65bb7a5e
  A /home/agent/.npm/_cacache/content-v2/sha512/0c
  A /home/agent/.npm/_cacache/content-v2/sha512/0c/1e
  A /home/agent/.npm/_cacache/content-v2/sha512/0c/1e/352a7b28ba198169b8cc28bccc5c8a4bb3a4ffafc3137ebce9ab8629fca1d8cc6cfcf23b9c47fa3a1cce11c544bd1688cd20e776acf4edcef2b30de22747
  A /home/agent/.npm/_cacache/content-v2/sha512/21
  A /home/agent/.npm/_cacache/content-v2/sha512/21/03
  A /home/agent/.npm/_cacache/content-v2/sha512/21/03/be3726fdfd0653989e88ffebb0eebfdcf512ecaa9be2b1ec85eca8accae498f49333dba4df06f77f3f629a0e27a44b030317077268a245057efb856ab66a
  A /home/agent/.npm/_cacache/content-v2/sha512/27
  A /home/agent/.npm/_cacache/content-v2/sha512/27/1c
  A /home/agent/.npm/_cacache/content-v2/sha512/27/1c/5fba955bec4f57c16464bcbf17332f75f28d0db810f2a199c481a05ba63acd88e1baaf1e3e40dcb235bfa241b151c2e34818d2c20d5ceb4fab1543af02be
  A /home/agent/.npm/_cacache/content-v2/sha512/29
  A /home/agent/.npm/_cacache/content-v2/sha512/29/24
  A /home/agent/.npm/_cacache/content-v2/sha512/29/24/2b5286f1882430ce5eb3aca620bc55b2fd7e55490cdea12516eebf87bb8ea6b5ee45bb50bace3b1706b5d4b99fa161f6a2457b0a3ba815432939ba5594c5
  A /home/agent/.npm/_cacache/content-v2/sha512/3b
  A /home/agent/.npm/_cacache/content-v2/sha512/3b/a7
  A /home/agent/.npm/_cacache/content-v2/sha512/3b/a7/373633953a045b790f3f0e5c09f1c46b2877b85349204b8b7103b2fabcb1c3f424816310e963d6ccb6a8e40e5271819103f61fe310a0b2e76c3df6e396cf
  A /home/agent/.npm/_cacache/content-v2/sha512/46
  A /home/agent/.npm/_cacache/content-v2/sha512/46/dd
  A /home/agent/.npm/_cacache/content-v2/sha512/46/dd/79cb7db0a9c9d294c7b9a3e1c9a48cc68efe70715b2eda779947e01216e8f7c256c85018132e0cd40e62240bf9ae58bca317305c79d341fe980a8ed0819c
  A /home/agent/.npm/_cacache/content-v2/sha512/53
  A /home/agent/.npm/_cacache/content-v2/sha512/53/43
  A /home/agent/.npm/_cacache/content-v2/sha512/53/43/46e687d5b1c327a19a036acf4d51f67ee9d0dcdba4e6d72841069711d8b8a8b5e2f3cb87722a3c585454c58d2d148a7aa228b9f48897db0f31b85d438d8e
  A /home/agent/.npm/_cacache/content-v2/sha512/54
  A /home/agent/.npm/_cacache/content-v2/sha512/54/99
  A /home/agent/.npm/_cacache/content-v2/sha512/54/99/aa04d2de02486ab3077ca0f2a56bc429b67068e5842e3a09b63ae08bdc7f0e2f8494bcbdc1c150a506830ab73c21c4a9c878e0455fd310c15ea166e0caab
  A /home/agent/.npm/_cacache/content-v2/sha512/71
  A /home/agent/.npm/_cacache/content-v2/sha512/71/af
  A /home/agent/.npm/_cacache/content-v2/sha512/71/af/e03dd4743939df9d4dcc20abc62465ff9089562ca79ef59476af0eaa19dcd837fe49cfed03053b1867d29c0e1e09fde86cc0debc3cf48e94a4dc21db24a2
  A /home/agent/.npm/_cacache/content-v2/sha512/7d
  A /home/agent/.npm/_cacache/content-v2/sha512/7d/09
  A /home/agent/.npm/_cacache/content-v2/sha512/7d/09/1a0a990b61e6d52898246d4fc6d4537b9e637bf6b10e4f044528bd1f4fd56c994a35b0bd693b420008f7b646b0dbbd556d7f9de75407ef06c9aac9604a5c
  A /home/agent/.npm/_cacache/content-v2/sha512/83
  A /home/agent/.npm/_cacache/content-v2/sha512/83/00
  A /home/agent/.npm/_cacache/content-v2/sha512/83/00/73e7326607e1461a14d07930396852b7d1e67715b05659f86c03e060bd52eef6da284087e94c61b9be844f910235d487b90225560e34b760a6d3c3009c49
  A /home/agent/.npm/_cacache/content-v2/sha512/a2
  A /home/agent/.npm/_cacache/content-v2/sha512/a2/04
  A /home/agent/.npm/_cacache/content-v2/sha512/a2/04/23e836bbe4fd55f289f04d3a75609d114d71cafbe9215de771f5f7927a67bbabd2b04c3691222e03863f42e94d385538c900d4a9b36c3413cae4031c75be
  A /home/agent/.npm/_cacache/content-v2/sha512/bd
  A /home/agent/.npm/_cacache/content-v2/sha512/bd/45
  A /home/agent/.npm/_cacache/content-v2/sha512/bd/45/ac2a80e6fb936172d8896b3a48c1e88cb862f4a91abf8b92fb43efc965f60ad063afd53146eb71659127db776fe09ccf05f427a79cc91443f683a3c5da33
  A /home/agent/.npm/_cacache/content-v2/sha512/ca
  A /home/agent/.npm/_cacache/content-v2/sha512/ca/6d
  A /home/agent/.npm/_cacache/content-v2/sha512/ca/6d/8b116c4aa05a1d5dd2602239916569cfcfc16abed52494e0b4ff6f8df1f86cedab7d165ecd032dc092278e49937c994d7cd3b9678f786a6212f116d40f97
  A /home/agent/.npm/_cacache/content-v2/sha512/d5
  A /home/agent/.npm/_cacache/content-v2/sha512/d5/53
  A /home/agent/.npm/_cacache/content-v2/sha512/d5/53/8cb41012ff957dbda9b9725b79d4a64703c3c6cbdaceda3feebf915836e5f8b4a9b9e17ed7ce83b2ea2ad14a46ec95a2b4658056de655f144361f8303635
  A /home/agent/.npm/_cacache/content-v2/sha512/d9
  A /home/agent/.npm/_cacache/content-v2/sha512/d9/6a
  A /home/agent/.npm/_cacache/content-v2/sha512/d9/6a/1a0ccd3c0101a1beedb723fe0505f401a30d12954770b6332c8da594d8c2f080be22f74dc5024ec936ed3afad5345ec356e501c7fed6b1982a7fc4270a92
  A /home/agent/.npm/_cacache/content-v2/sha512/f3
  A /home/agent/.npm/_cacache/content-v2/sha512/f3/d8
  A /home/agent/.npm/_cacache/content-v2/sha512/f3/d8/7d8a5004d254da1898a9d856c0fdb44740c4c3c3f08d83eb014c1c7cc840b63f332f8e6383a9f94663654982b5c7efc3e59ac06b0968b9d764bd2daa7fd8
  A /home/agent/.npm/_cacache/index-v5
  A /home/agent/.npm/_cacache/index-v5/05
  A /home/agent/.npm/_cacache/index-v5/05/da
  A /home/agent/.npm/_cacache/index-v5/05/da/b61db33a7e6fcf087da379f3721811b3f184139f28502d524003405d2714
  A /home/agent/.npm/_cacache/index-v5/1c
  A /home/agent/.npm/_cacache/index-v5/1c/05
  A /home/agent/.npm/_cacache/index-v5/1c/05/696a8e839cbfb692199e16937263bd88911279ca789624cab1feb1b62f1f
  A /home/agent/.npm/_cacache/index-v5/2b
  A /home/agent/.npm/_cacache/index-v5/2b/1b
  A /home/agent/.npm/_cacache/index-v5/2b/1b/0c9622df0e8a899a5033b8c363f97d16b249f6fe51364d4c1ed795c3c32e
  A /home/agent/.npm/_cacache/index-v5/31
  A /home/agent/.npm/_cacache/index-v5/31/b9
  A /home/agent/.npm/_cacache/index-v5/31/b9/6f4765b4224cd87e72db0fc90b9753fb93d45bc031435734154a050ba0b3
  A /home/agent/.npm/_cacache/index-v5/3f
  A /home/agent/.npm/_cacache/index-v5/3f/b5
  A /home/agent/.npm/_cacache/index-v5/3f/b5/768f077b96e18c9b12ce33096ce1fcff6a8970754561449cb62722e93644
  A /home/agent/.npm/_cacache/index-v5/89
  A /home/agent/.npm/_cacache/index-v5/89/a0
  A /home/agent/.npm/_cacache/index-v5/89/a0/bfa29b6f6dd6d076e5be806eebca32586b46f4a7adcba9ab76bfc03e7ad1
  A /home/agent/.npm/_cacache/index-v5/8f
  A /home/agent/.npm/_cacache/index-v5/8f/98
  A /home/agent/.npm/_cacache/index-v5/8f/98/d0b612179c1ee3ee5971fd962d50244859eb2cd1019dd30e73392122b022
  A /home/agent/.npm/_cacache/index-v5/ad
  A /home/agent/.npm/_cacache/index-v5/ad/a0
  A /home/agent/.npm/_cacache/index-v5/ad/a0/12100d721273755db112241301dc2706902c4935ccd229956104de4e4fe7
  A /home/agent/.npm/_cacache/index-v5/bd
  A /home/agent/.npm/_cacache/index-v5/bd/08
  A /home/agent/.npm/_cacache/index-v5/bd/08/bb86ba468e5bc401529e52de3b8ba075338893f469775938e42ebd04073d
  A /home/agent/.npm/_cacache/index-v5/bf
  A /home/agent/.npm/_cacache/index-v5/bf/53
  A /home/agent/.npm/_cacache/index-v5/bf/53/c643f047d385e390e4b7b4d29f5957a6bb84e9e3fdf1fa5f09c8fef4450c
  A /home/agent/.npm/_cacache/index-v5/d7
  A /home/agent/.npm/_cacache/index-v5/d7/d8
  A /home/agent/.npm/_cacache/index-v5/d7/d8/99ffef73c1f258a8d4f453aadefa5299c73fbd07ae424d0b69429eedbe71
  A /home/agent/.npm/_cacache/index-v5/dc
  A /home/agent/.npm/_cacache/index-v5/dc/d0
  A /home/agent/.npm/_cacache/index-v5/dc/d0/b6cb86e8a07de1c66a766988d0f2bfd6e91c8eac8e1ffc26670132575f14
  A /home/agent/.npm/_cacache/index-v5/de
  A /home/agent/.npm/_cacache/index-v5/de/ff
  A /home/agent/.npm/_cacache/index-v5/de/ff/f7fb4442679371dd78cf820d55414fba9b114c21da5fa074dddaaefb1024
  A /home/agent/.npm/_cacache/index-v5/f2
  A /home/agent/.npm/_cacache/index-v5/f2/15
  A /home/agent/.npm/_cacache/index-v5/f2/15/47ecc4de437d6a4b8dd58e43ddd37bc7909a7aa5ceb92126ccbb1ac5e733
  A /home/agent/.npm/_cacache/index-v5/f4
  A /home/agent/.npm/_cacache/index-v5/f4/24
  A /home/agent/.npm/_cacache/index-v5/f4/24/58004a309cd78f71e3cd7892290678a702d796b7a783aecff6ef952037c4
  A /home/agent/.npm/_cacache/index-v5/f4/26
  A /home/agent/.npm/_cacache/index-v5/f4/26/77f77416be3ee0710cb97f2b22e047d817c09c3e232658a7b4aee0d5494a
  A /home/agent/.npm/_cacache/index-v5/f4/c5
  A /home/agent/.npm/_cacache/index-v5/f4/c5/11cd946eabff23dd99d3f5509f37bcff5270e518d3e9721e89851153f29f
  A /home/agent/.npm/_cacache/index-v5/fb
  A /home/agent/.npm/_cacache/index-v5/fb/82
  A /home/agent/.npm/_cacache/index-v5/fb/82/5df1718069e939cc0241a011755c5af560f9bb680f9c61593c9c9017a8e7
  A /home/agent/.npm/_cacache/tmp
  A /home/agent/.npm/_logs
  A /home/agent/.npm/_logs/2026-12-15T03_43_52_303Z-debug-0.log
  A /home/agent/.npm/_update-notifier-last-checked
  A /home/agent/probe-target
  A /home/agent/probe-target/opencode.json
  C /home/probe
  A /home/probe/.probe-out
  A /home/probe/.probe-out/after-env-OPENCODE_CONFIG_DIR.txt
  A /home/probe/.probe-out/after-envfile-OPENCODE_CONFIG.txt
  A /home/probe/.probe-out/baseline-env-OPENCODE_CONFIG_DIR.txt
  A /home/probe/.probe-out/baseline-envfile-OPENCODE_CONFIG.txt
  A /home/probe/.probe-out/behaviour-env-OPENCODE_CONFIG_DIR.cmd
  A /home/probe/.probe-out/behaviour-env-OPENCODE_CONFIG_DIR.exit-code
  A /home/probe/.probe-out/behaviour-env-OPENCODE_CONFIG_DIR.txt
  A /home/probe/.probe-out/behaviour-envfile-OPENCODE_CONFIG.cmd
  A /home/probe/.probe-out/behaviour-envfile-OPENCODE_CONFIG.exit-code
  A /home/probe/.probe-out/behaviour-envfile-OPENCODE_CONFIG.txt
  A /home/probe/.probe-out/delta-env-OPENCODE_CONFIG_DIR.txt
  A /home/probe/.probe-out/delta-envfile-OPENCODE_CONFIG.txt
  A /home/probe/.probe-out/help.cmd
  A /home/probe/.probe-out/help.exit-code
  A /home/probe/.probe-out/help.txt
  A /home/probe/.probe-out/install.cmd
  A /home/probe/.probe-out/install.exit-code
  A /home/probe/.probe-out/install.txt
  A /home/probe/.probe-out/service-stop-dir.cmd
  A /home/probe/.probe-out/service-stop-dir.exit-code
  A /home/probe/.probe-out/service-stop-dir.txt
  A /home/probe/.probe-out/service-stop-file.cmd
  A /home/probe/.probe-out/service-stop-file.exit-code
  A /home/probe/.probe-out/service-stop-file.txt
  A /home/probe/.probe-out/strings.txt
  A /home/probe/.probe-out/version.cmd
  A /home/probe/.probe-out/version.exit-code
  A /home/probe/.probe-out/version.extracted
  A /home/probe/.probe-out/version.txt
  A /home/probe/.probe-state
  A /home/probe/.probe-state/failures
  A /home/probe/.probe-state/pristine
  A /home/probe/.probe-state/pristine/1.tar
  A /home/probe/.probe-state/pristine/2.tar
  A /home/probe/.probe-state/pristine/3.tar
  A /home/probe/.probe-state/pristine/index
  A /home/probe/.probe-state/steps
  A /src
  C /tmp
  A /tmp/.bun-1001-71b650bef1b3e52c.node
  A /tmp/.bun-1001-89812e6e6a68aaeb.so
  A /tmp/.bun-1001-da9738bc73d0eed8.so
  A /tmp/node-compile-cache
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/00bf0630
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/00e7fb07
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/01c08d40
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0275a71a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/027fd99b
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/029c3683
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/03bfe4fd
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/04e65cde
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/052c232d
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0535d717
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/053fed39
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0555bc32
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/077049fd
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/09587c8c
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/09a7ebaf
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/09cc6bf3
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0abe949a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0b00cc65
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0bb0939e
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0c15d042
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0c92995d
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0cb643b3
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0d738cfc
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0da616be
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0e32632a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0eba5d40
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0f16a34a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/0f96f96d
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1002e6f0
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/107ab572
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/108868d6
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/10f112e9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1134cedf
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/121174e4
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1215b633
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/129c9ca9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/12eb0ec0
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/13581cd4
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/138d8b8a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/14003ba0
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1400e130
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/14321a91
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1464282f
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/161e91c9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/165e65c4
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/16c0288e
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/16d89fbf
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/17ec4ef0
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/193e2733
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/19c64358
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1a11b592
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1a717684
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1ae914af
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1b711ba2
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1c4e1590
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1d0a3031
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1e2f7071
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1e6ddd85
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1eb6ec67
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/1f2f0e9a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/20b81e57
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/20cadba9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/21c61b6a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/23971331
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/23976ea8
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2476a3c1
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2512a231
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2548310c
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/262de1a0
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2669a8be
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/26851a55
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/27893977
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/279cf8d9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/28f6ca10
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/29564910
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2afb5617
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2b47d793
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2b72d99e
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2b80aaeb
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2bb97a42
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2c1bd91e
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2d189c75
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2d333828
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2d8bd46c
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2ec2cb17
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2ee203d7
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2f8c9e26
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/2fc52dda
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/30838e72
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/30909de6
    [truncated: more than 300 lines]
