custody: ci
run-id: 47893534232
run-url: https://github.com/ckir/aiprofiles/actions/runs/47893534232
harness-commit: 0b5801b0d106438b167774ef0e3702c38e99e2f6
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
  opencode v2.4.5
version-extracted: v2.4.5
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
  # scanned 11 file(s), 1359595570 byte(s) under /home/agent/.local/lib/node_modules/@opencode/cli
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
  CLOUDFLARE_API_TOKEN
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
  A /home/agent/.npm/_cacache/content-v2/sha512/04
  A /home/agent/.npm/_cacache/content-v2/sha512/04/96
  A /home/agent/.npm/_cacache/content-v2/sha512/04/96/fd55e8137998beacb290cb436d6c56212edb848807f521432a62d7e3b48bc4a9e6573dafa00998b48ddbdbd427c70895a35745d68848dd7b18364f42aa6b
  A /home/agent/.npm/_cacache/content-v2/sha512/05
  A /home/agent/.npm/_cacache/content-v2/sha512/05/f5
  A /home/agent/.npm/_cacache/content-v2/sha512/05/f5/17acca2702a38ee624b1a212e3a89d1709d8cf800ecacc52f0be27b42cd60c0f5f9bbb741d4e30d4203d06b28bc4b35a690e9ae79973ef148e65ee923131
  A /home/agent/.npm/_cacache/content-v2/sha512/25
  A /home/agent/.npm/_cacache/content-v2/sha512/25/c2
  A /home/agent/.npm/_cacache/content-v2/sha512/25/c2/d8bffd9e55f1ad07c1a7a38d156f87dbe44cb3615bb4dd9ecb81ccfd98a1d9a9bbf6dbde12c1cd518365458dcecdc0b2c9746022e27bfb93aac37a60e919
  A /home/agent/.npm/_cacache/content-v2/sha512/2c
  A /home/agent/.npm/_cacache/content-v2/sha512/2c/81
  A /home/agent/.npm/_cacache/content-v2/sha512/2c/81/78caba68c64d74f35dd9469afe09dbede28fe510e8c43655068914290f82ea57050f1ca51abb07c7aaa8b990c3f33a2c2a69f0669f6d33a1ed300613543a
  A /home/agent/.npm/_cacache/content-v2/sha512/49
  A /home/agent/.npm/_cacache/content-v2/sha512/49/28
  A /home/agent/.npm/_cacache/content-v2/sha512/49/28/100ffa45ab8fb1ceed9b9565cd9a0e3ee482a76f40cd96e0f4964efc1be745dfcadbb6ab98a4a772d28a2ee407906b24f3f1f302b348b68195bf3bf707ef
  A /home/agent/.npm/_cacache/content-v2/sha512/4e
  A /home/agent/.npm/_cacache/content-v2/sha512/4e/1c
  A /home/agent/.npm/_cacache/content-v2/sha512/4e/1c/f401f9e3a8577d2e4097823ab0690addc3083cc1296ec2ce7616470ea6bd4a54721e3a383ef689d3bb8815c6ad566aaa7c72558984791f8c316ec7ec84c9
  A /home/agent/.npm/_cacache/content-v2/sha512/4e/4d
  A /home/agent/.npm/_cacache/content-v2/sha512/4e/4d/2c87157d0d3b9a03172b2903d29b59301af316530e983513dddcc0e63f6f00a52412e12898f0e44bd3e5cc2d957d000c56307c5807623f3d2c1c39145fe9
  A /home/agent/.npm/_cacache/content-v2/sha512/56
  A /home/agent/.npm/_cacache/content-v2/sha512/56/43
  A /home/agent/.npm/_cacache/content-v2/sha512/56/43/674b7413a2b09931e9c8d44f41fab8d0a8ce6cdafc85a3da0e301f362551050f3d9c0ef48c7ccc84029ce97423466c145f1f5c8f1ba8f72ea82524b99028
  A /home/agent/.npm/_cacache/content-v2/sha512/63
  A /home/agent/.npm/_cacache/content-v2/sha512/63/93
  A /home/agent/.npm/_cacache/content-v2/sha512/63/93/761bd08adcecb2340df6cb8908ff3b90cad2c078e240581241fc618956d4b3edc675c361ccfa645dd462ae539d7ef2d414ae12c49aaf7ab9a09f245d2631
  A /home/agent/.npm/_cacache/content-v2/sha512/69
  A /home/agent/.npm/_cacache/content-v2/sha512/69/41
  A /home/agent/.npm/_cacache/content-v2/sha512/69/41/44c922d13e7c7e64df361c40e51232836621e867b320d68fd063dd59a064db56461111ea2c5f513b5e943125fb8a3f6957e40bcab446b1691dbd8b575d6f
  A /home/agent/.npm/_cacache/content-v2/sha512/72
  A /home/agent/.npm/_cacache/content-v2/sha512/72/8e
  A /home/agent/.npm/_cacache/content-v2/sha512/72/8e/cd37be28db64f0c6b3680bb54172b3c38fe18cd7bb5049c4e157019402c30c94274f5f5069ad39c9b3ef059dc4e7ac9bd6a4c21e4b50f002f11008d36474
  A /home/agent/.npm/_cacache/content-v2/sha512/77
  A /home/agent/.npm/_cacache/content-v2/sha512/77/49
  A /home/agent/.npm/_cacache/content-v2/sha512/77/49/ccbfab76324314ad8e27bbf6d1c37c62cd4d7bf9fb64a197faa29b7bcdefb80eda0ae5021efd4584924eb37ec500f0d64f6c693e1838690fc6521000a49d
  A /home/agent/.npm/_cacache/content-v2/sha512/b0
  A /home/agent/.npm/_cacache/content-v2/sha512/b0/99
  A /home/agent/.npm/_cacache/content-v2/sha512/b0/99/fbd70476b9ef9d6d89e6ca49fcc90f020890a9fb3446400f53d2523974888d283a03e350900b0c705c4a58c7c4e78cba19e32bb278c14d5f145d6def59d8
  A /home/agent/.npm/_cacache/content-v2/sha512/b7
  A /home/agent/.npm/_cacache/content-v2/sha512/b7/33
  A /home/agent/.npm/_cacache/content-v2/sha512/b7/33/848cdff912d97eeb66e4e6707d2995e1a3014df6c0627cf689acb5e3f81723df5e06dd50888788f5f9052735b3d56dbf39d245b0b743c663725a616f7662
  A /home/agent/.npm/_cacache/content-v2/sha512/be
  A /home/agent/.npm/_cacache/content-v2/sha512/be/53
  A /home/agent/.npm/_cacache/content-v2/sha512/be/53/eba917f8fee447a23e74b086ac4517d712db031f11d0f060a035a64755f6fc2de328f30629324c0e7319fbeb1c69a1661d4cf9845e8b9fe5d0481ab97d69
  A /home/agent/.npm/_cacache/content-v2/sha512/ca
  A /home/agent/.npm/_cacache/content-v2/sha512/ca/7f
  A /home/agent/.npm/_cacache/content-v2/sha512/ca/7f/822001c30a5556a815c2d744e8123ca5c91a942e2dedf2501cfdd2a78b40a39f701b46f0df8a47b8a1e22b6052071f21745bfedfdd7a8cb65933d4307602
  A /home/agent/.npm/_cacache/content-v2/sha512/eb
  A /home/agent/.npm/_cacache/content-v2/sha512/eb/2c
  A /home/agent/.npm/_cacache/content-v2/sha512/eb/2c/e2059c5ba35de7396f0b856f98172507f9291c0b1e4e05492538fa56ad75f87a97e09b56cd964e9abf84cd95b88e3342a0186017348a7f8ff33fe3c4bcaf
  A /home/agent/.npm/_cacache/content-v2/sha512/f7
  A /home/agent/.npm/_cacache/content-v2/sha512/f7/d0
  A /home/agent/.npm/_cacache/content-v2/sha512/f7/d0/9046b2f05ccbd404c79c265c1cd2b29c797f0ce33c5020b51382aadfec5d598df5446182166678e124fdde6ba5988297ff89f723df0d019354f8904fef15
  A /home/agent/.npm/_cacache/index-v5
  A /home/agent/.npm/_cacache/index-v5/08
  A /home/agent/.npm/_cacache/index-v5/08/ac
  A /home/agent/.npm/_cacache/index-v5/08/ac/7e6d3180d482f5e8b34729b7592f9101b91d21b48aecab6a9aacbe2df320
  A /home/agent/.npm/_cacache/index-v5/2b
  A /home/agent/.npm/_cacache/index-v5/2b/1b
  A /home/agent/.npm/_cacache/index-v5/2b/1b/0c9622df0e8a899a5033b8c363f97d16b249f6fe51364d4c1ed795c3c32e
  A /home/agent/.npm/_cacache/index-v5/31
  A /home/agent/.npm/_cacache/index-v5/31/b9
  A /home/agent/.npm/_cacache/index-v5/31/b9/6f4765b4224cd87e72db0fc90b9753fb93d45bc031435734154a050ba0b3
  A /home/agent/.npm/_cacache/index-v5/3f
  A /home/agent/.npm/_cacache/index-v5/3f/b5
  A /home/agent/.npm/_cacache/index-v5/3f/b5/768f077b96e18c9b12ce33096ce1fcff6a8970754561449cb62722e93644
  A /home/agent/.npm/_cacache/index-v5/5b
  A /home/agent/.npm/_cacache/index-v5/5b/48
  A /home/agent/.npm/_cacache/index-v5/5b/48/5157d91534aca02ff06d1134aae75547341e916ddcdec5cd91f2ee079af0
  A /home/agent/.npm/_cacache/index-v5/65
  A /home/agent/.npm/_cacache/index-v5/65/1d
  A /home/agent/.npm/_cacache/index-v5/65/1d/7622d2deb88f338f43fd3160d69a11952ba044887c6b2236f666a781dcb1
  A /home/agent/.npm/_cacache/index-v5/68
  A /home/agent/.npm/_cacache/index-v5/68/34
  A /home/agent/.npm/_cacache/index-v5/68/34/d77091ea0e9fdaf2bad586b15b80b3d64401e545c7b4aaaf88d1f61ee826
  A /home/agent/.npm/_cacache/index-v5/89
  A /home/agent/.npm/_cacache/index-v5/89/a0
  A /home/agent/.npm/_cacache/index-v5/89/a0/bfa29b6f6dd6d076e5be806eebca32586b46f4a7adcba9ab76bfc03e7ad1
  A /home/agent/.npm/_cacache/index-v5/ad
  A /home/agent/.npm/_cacache/index-v5/ad/a0
  A /home/agent/.npm/_cacache/index-v5/ad/a0/12100d721273755db112241301dc2706902c4935ccd229956104de4e4fe7
  A /home/agent/.npm/_cacache/index-v5/ba
  A /home/agent/.npm/_cacache/index-v5/ba/ea
  A /home/agent/.npm/_cacache/index-v5/ba/ea/1760b59557e000ef1e5bca8b937eae60e163be3c932df63cfd692665266e
  A /home/agent/.npm/_cacache/index-v5/bf
  A /home/agent/.npm/_cacache/index-v5/bf/53
  A /home/agent/.npm/_cacache/index-v5/bf/53/c643f047d385e390e4b7b4d29f5957a6bb84e9e3fdf1fa5f09c8fef4450c
  A /home/agent/.npm/_cacache/index-v5/d7
  A /home/agent/.npm/_cacache/index-v5/d7/d8
  A /home/agent/.npm/_cacache/index-v5/d7/d8/99ffef73c1f258a8d4f453aadefa5299c73fbd07ae424d0b69429eedbe71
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
  A /home/agent/.npm/_logs/2026-12-07T18_42_11_797Z-debug-0.log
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
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/312d1339
    [truncated: more than 300 lines]
