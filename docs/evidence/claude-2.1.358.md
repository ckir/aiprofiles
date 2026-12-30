custody: ci
run-id: 52724684102
run-url: https://github.com/ckir/aiprofiles/actions/runs/52724684102
harness-commit: 320a20e6ba8ec3af894c9067a9f3f6b4fc770546
---
install:
  npm install --global @anthropic-ai/claude-code
exit-codes:
  install 0
  version 0
  help 0
  behaviour-env-CLAUDE_CONFIG_DIR 0
probe-exit: 0
version:
  2.1.358 (Claude Code)
version-extracted: 2.1.358
help:
  Usage: claude [options] [command] [prompt]
  
  Claude Code - starts an interactive session by default, use -p/--print for
  non-interactive output
  
  Arguments:
    prompt                                Your prompt
  
  Options:
    --add-dir <directories...>            More directories Claude can access
    --agent <agent>                       Agent for the current session. Overrides
                                          the 'agent' setting.
    --agents <json-or-file>               JSON object defining custom agents, or
                                          with --print the path to a file that
                                          holds one (e.g. '{"reviewer":
                                          {"description": "Reviews code",
                                          "prompt": "You are a code reviewer"}}')
    --allow-account-switch                When resuming, let your current sign-in
                                          continue a session that was started with
                                          another account or an API key (only
                                          works with --print)
    --allow-dangerously-skip-permissions  Enable bypassing all permission checks
                                          as an option, without it being enabled
                                          by default. Recommended only for
                                          sandboxes with no internet access.
    --allowedTools, --allowed-tools <tools...>
        Comma or space-separated list of tool names to allow (e.g. "Bash(git *)
        Edit")
    --append-system-prompt <prompt>       Add text to the end of the default
                                          system prompt
    --autocompact <auto|tokens>           Auto-compact window size (auto, or at
                                          least 100k tokens)
    --ax-screen-reader                    Render screen-reader friendly output
                                          (flat text, no decorative borders or
                                          animations).
    --bg, --background                    Start the session in the background and
                                          return immediately. Prints the id that
                                          `claude attach`, `logs`, `stop` and `rm`
                                          take; `claude agents` lists them. With
                                          --resume <session-id>, continues that
                                          session in the background under the same
                                          ID, or starts a copy and says so when
                                          the session is already running
    --bare                                Minimal mode: skip hooks (those defined
                                          in settings and by installed plugins;
                                          features built into Claude Code and the
                                          hooks of your organization's managed
                                          plugins are unaffected), LSP, plugin
                                          sync, attribution, auto-memory,
                                          background prefetches, keychain reads,
                                          and CLAUDE.md auto-discovery. Sets
                                          CLAUDE_CODE_SIMPLE=1. Anthropic auth is
                                          strictly ANTHROPIC_API_KEY or
                                          apiKeyHelper via --settings (OAuth and
                                          keychain are never read). Third-party
                                          providers (Bedrock/Vertex/Foundry) use
                                          their own credentials. Skills still
                                          resolve via /skill-name. Explicitly
                                          provide context via:
                                          --system-prompt[-file],
                                          --append-system-prompt[-file], --add-dir
                                          (CLAUDE.md dirs), --mcp-config,
                                          --settings, --agents, --plugin-dir.
    --betas <betas...>                    Beta headers to include in API requests
                                          (API key users only)
    --brief                               Turn on the SendUserMessage tool, which
                                          Claude uses to message you
    --chrome                              Turn on Claude in Chrome
    --cloud [description|session_id|url]  Create a cloud session with the given
                                          description, or attach to an existing
                                          one by session ID or claude.ai/code URL
    -c, --continue                        Continue the most recent conversation in
                                          the current directory
    --dangerously-skip-permissions        Bypass all permission checks.
                                          Recommended only for sandboxes with no
                                          internet access.
    -d, --debug [filter]                  Enable debug mode with optional category
                                          filtering (e.g., --debug=hooks,mcp or
                                          --debug='!hooks,!mcp')
    --debug-file <path>                   Write debug logs to a specific file path
                                          (implicitly enables debug mode)
    --desktop                             Open in the Claude Desktop app instead
                                          of the terminal (with --continue or
                                          --resume <id> to pick the session)
    --disable-slash-commands              Disable all skills and commands
    --disallowedTools, --disallowed-tools <tools...>
        Comma or space-separated list of tool names to deny (e.g. "Bash(git *)
        Edit")
    --effort <level>                      Effort level for the current session
                                          (low, medium, high, xhigh, max)
    --environment <environment_id>        Create a new cloud session that runs on
                                          the given self-hosted environment
                                          (ccpool_...).
    --exclude-dynamic-system-prompt-sections
        Move per-machine sections (cwd, env info, memory paths, git status) from
        the system prompt into the first user message. Improves cross-user
        prompt-cache reuse. Only applies with the default system prompt (ignored
        with --system-prompt). (default: false)
    --fallback-model <model>              Models to fall back to when the main
                                          model is busy or unavailable
                                          (comma-separated, in order). The main
                                          model is tried again at the start of
                                          each turn.
    --file <specs...>                     Files to download at startup. Format:
                                          file_id:relative_path (e.g., --file
                                          file_abc:doc.txt file_def:img.png)
    --fork-session                        When resuming, create a new session ID
                                          instead of reusing the original (use
                                          with --resume or --continue)
    --forward-subagent-text               Forward subagent text and thinking
                                          blocks as assistant/user messages with
                                          parent_tool_use_id set (only works with
                                          --print and --output-format=stream-json)
    --from-pr [value]                     Resume a session linked to a PR by
                                          number or URL, or pick from a list
                                          (optionally with a search term)
    -h, --help                            Display help for command
    --ide                                 Automatically connect to IDE on startup
                                          if exactly one valid IDE is available
    --include-hook-events                 Include all hook lifecycle events in the
                                          output stream (only works with
                                          --output-format=stream-json)
    --include-partial-messages            Include partial message chunks as they
                                          arrive (only works with --print and
                                          --output-format=stream-json)
    --input-format <format>               Input format (only works with --print):
                                          "text" (default), or "stream-json"
                                          (realtime streaming input) (choices:
                                          "text", "stream-json")
    --json-schema <schema>                JSON Schema for structured output
                                          validation (only works with --print).
                                          Example:
                                          {"type":"object","properties":{"name":{"type":"string"}},"required":["name"]}
    --max-budget-usd <amount>             Maximum dollar amount to spend on API
                                          calls (only works with --print)
    --mcp-config <configs...>             Load MCP servers from JSON files or
                                          strings (space-separated)
    --model <model>                       Model for the current session. Use an
                                          alias for the latest model (e.g.
                                          'fable', 'opus', or 'sonnet') or a
                                          model's full name.
    -n, --name <name>                     Set a display name for this session
                                          (shown in the prompt box, /resume
                                          picker, and terminal title). Also names
                                          a new cloud session.
    --no-chrome                           Turn off Claude in Chrome
    --no-session-persistence              Don't save sessions to disk; they can't
                                          be resumed (only works with --print)
    --output-format <format>              Output format (only works with --print):
                                          "text" (default), "json" (single
                                          result), or "stream-json" (realtime
                                          streaming) (choices: "text", "json",
                                          "stream-json")
    --permission-mode <mode>              Permission mode to use for the session
                                          (choices: "acceptEdits", "auto",
                                          "bypassPermissions", "manual",
                                          "dontAsk", "plan")
    --permission-prompts <target>         Who answers permission prompts with
                                          --print: "host" (the SDK host or
                                          --permission-prompt-tool) or "none"
                                          (nobody: anything that would prompt is
                                          denied automatically; the permission
                                          mode still decides everything else)
                                          (choices: "host", "none", default:
                                          "host")
    --plugin-dir <path>                   Load a plugin from a directory or .zip
                                          for this session only; a folder of
                                          plugins loads each child (repeatable:
                                          --plugin-dir A --plugin-dir B.zip)
                                          (default: [])
    --plugin-url <url>                    Fetch a plugin .zip from a URL for this
                                          session only (repeatable: --plugin-url A
                                          --plugin-url B) (default: [])
    -p, --print                           Print response and exit (useful for
                                          pipes). Note: The workspace trust dialog
                                          is skipped when Claude is run in
                                          non-interactive mode (via -p, or when
                                          stdout is not a TTY, e.g. piped or
                                          redirected output). Only use this in
                                          directories you trust. Settings files
                                          that fail validation are silently
                                          ignored in this mode (no error dialog is
                                          shown).
    --prompt-suggestions [value]          Turn on prompt suggestions. In print/SDK
                                          mode, sends a prompt_suggestion message
                                          after each turn with a predicted next
                                          user prompt (choices: "true", "false",
                                          "1", "0", "yes", "no", "on", "off",
                                          preset: "true")
    --remote-control [name]               Start an interactive session with Remote
                                          Control enabled (optionally named)
    --remote-control-session-name-prefix <prefix>
        Prefix for auto-generated Remote Control session names (default: hostname)
    --replay-user-messages                Re-emit user messages from stdin back on
                                          stdout for acknowledgment (only works
                                          with --input-format=stream-json and
                                          --output-format=stream-json)
    --restricted                          Restricted mode: removes the built-in
                                          tools that run commands or code (Bash,
                                          PowerShell and the other code-running
    [truncated: more than 200 lines]
strings:
  # /home/agent/.local/bin/claude -> /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/bin/claude.exe
  # scanned 11 file(s), 653132385 byte(s) under /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code
  documented ANTHROPIC_API_KEY: present
  documented ANTHROPIC_AUTH_TOKEN: present
  documented ANTHROPIC_PROFILE: present
  documented CLAUDE_CODE_OAUTH_TOKEN: present
  documented CLAUDE_CODE_OAUTH_REFRESH_TOKEN: present
  documented CLAUDE_CODE_USE_BEDROCK: present
  documented CLAUDE_CODE_USE_VERTEX: present
  documented CLAUDE_CODE_USE_FOUNDRY: present
  #
  # variable-shaped tokens that name a credential or a location, documented or not
  ABORT_ERRERR_ACCESS_DENIEDERR_AMBIGUOUS_ARGUMENTERR_ARG_NOT_ITERABLEERR_ASSERTIONERR_ASYNC_CALLBACKERR_ASYNC_TYPEERR_BODY_ALREADY_USEDERR_BORINGSSLERR_BROTLI_INVALID_PARAMERR_BUFFER_OUT_OF_BOUNDSERR_BUFFER_TOO_LARGEERR_CHILD_PROCESS_IPC_REQUIREDERR_CHILD_PROCESS_STDIO_MAXBUFFERERR_CLOSED_MESSAGE_PORTERR_CONSOLE_WRITABLE_STREAMERR_CONSTRUCT_CALL_INVALIDERR_CONSTRUCT_CALL_REQUIREDERR_CRYPTO_CUSTOM_ENGINE_NOT_SUPPORTEDERR_CRYPTO_ECDH_INVALID_FORMATERR_CRYPTO_ECDH_INVALID_PUBLIC_KEYERR_CRYPTO_HASH_F  [line truncated]
  ACCESSKEY
  ACCESS_KEY_ID
  ACCESS_TOKEN_WITH_AUTH_SCHEME
  ACCOUNTKEY
  ADDRCONFIG
  AES_KEY_SETUP_FAILED
  AGENT_PROXY_AUTH_TOKENANTHROPIC_API_KEYANTHROPIC_AUTH_TOKENANTHROPIC_AWS_API_KEYANTHROPIC_FEDERATION_RULE_IDANTHROPIC_FOUNDRY_API_KEYANTHROPIC_FOUNDRY_AUTH_TOKENANTHROPIC_IDENTITY_TOKEN_FILEANTHROPIC_ORGANIZATION_IDANTHROPIC_PROFILEANTHROPIC_WORKSPACE_IDAWS_BEARER_TOKEN_BEDROCKAWS_CONTAINER_CREDENTIALS_FULL_URIAWS_CONTAINER_CREDENTIALS_RELATIVE_URIAWS_ROLE_ARNAWS_WEB_IDENTITY_TOKEN_FILECLAUDE_CODE_ACCOUNT_TAGGED_IDCLAUDE_CODE_ACCOUNT_UUIDCLAUDE_CODE_API_KEY_FILE_DESCRIPTORCLAUDE_CODE_API_KEY_HEL  [line truncated]
  AI_ADDRCONFIG
  ALACRITTY_WINDOW_IDALLUSERSPROFILEANDROID_HOMEANDROID_SDK_ROOTAPP_URLAWS_CA_BUNDLEAWS_EXECUTION_ENVAWS_LAMBDA_FUNCTION_NAMEAZURE_FUNCTIONS_ENVIRONMENTCLAUDE_CODE_AUTO_MODE_REMOTE_BROWSERBUILDKITEBUN_CHROME_PATHBUN_INSTALL_CACHE_DIRCARGO_HTTP_CAINFOCDPATHCF_PAGESCIRCLECICLOUDSDK_ACTIVE_CONFIG_NAMECLOUDSDK_CONFIGCLOUDSDK_CORE_CUSTOM_CA_CERTS_FILECLOUDSDK_CORE_PROJECTCODER_WORKSPACE_NAMECODESPACESCOLORFGBGCOLORTERMCOMPUTERNAMECOMSPECCONTAINER_SANDBOX_MOUNT_POINTCURL_CA_BUNDLEC
  ALPHABETMODULO_MODEROUNDING_MODEDECIMAL_PLACESHTTP_STATUS_NON_AUTHORITATIVE_INFORMATIONPOW_PRECISIONHTTP_STATUS_RANGE_NOT_SATISFIABLEEXPONENTIAL_ATERR_CRYPTO_CUSTOM_ENGINE_NOT_SUPPORTED
  AM_EVENTAM_PREMAANTHROPIANT_OTELAPPROVEDAPP_ACCEARY_PATHASSIFIERASS_REQUATA_HOMEATE_HOMEAUTOUPDAAWS_ACCEAWS_DEFAAWS_ENDPAWS_REGIAWS_SECRAWS_SESSA
  ANTHROPIC_API_KEY
  ANTHROPIC_API_KEYO
  ANTHROPIC_AUTH_TOKEN
  ANTHROPIC_AUTH_TOKENI
  ANTHROPIC_CONFIG_DIR
  ANTHROPIC_ENVIRONMENT_KEY
  ANTHROPIC_FOUNDRY_API_KEY
  ANTHROPIC_FOUNDRY_AUTH_TOKEN
  ANTHROPIC_IDENTITY_TOKEN
  ANTHROPIC_IDENTITY_TOKEN_FILE
  ANTHROPIC_PROFILE
  ANTHROPIC_SCOPECLAUDE_CODE_MOCK_REMOTE_SETTINGS
  ANTHROPIC_SECRET_PLACEHOLDER_
  ANTHROPIC_UNIX_SOCKETANTHROPIC_AUTH_TOKEN
  ANTHROPIC_WEBHOOK_SIGNING_KEYC
  ANTHROPIC_WORK_IDANTHROPIC_WORK_SECRETI
  ANT_CLAUDE_CODE_METRICS_ENDPOINTANT_OTEL_EXPORTER_OTLP_ENDPOINTANT_OTEL_EXPORTER_OTLP_HEADERSANT_OTEL_EXPORTER_OTLP_PROTOCOLANT_OTEL_LOGS_EXPORTERANT_OTEL_METRICS_EXPORTERANT_OTEL_RESOURCE_ATTRIBUTESANT_OTEL_TRACES_EXPORTERBETA_TRACING_ENDPOINTCCR_MANAGED_OTLP_HEADERSCLAUDE_CODE_BENCH_LIVE_COUNTSCLAUDE_CODE_BYOC_ENABLE_DATADOGCLAUDE_CODE_DATADOG_FLUSH_INTERVAL_MSCLAUDE_CODE_DD_ERROR_TRACKING_FLUSH_INTERVAL_MSCLAUDE_CODE_DEBUG_LOGS_DIRCLAUDE_CODE_DEBUG_LOG_LEVELCLAUDE_CODE_DEBUG_REPAINTSCLAUDE_CO  [line truncated]
  APIKEY
  API_CERTIFICATE_CONFIG
  API_KEY
  API_KEY_
  API_KEY_L9
  API_KEY_URL
  API_KEY_WITH_CREDENTIALS_
  APPLICATION_CREDENTIALS
  APP_ENGINECOMPUTE_ENGINECLOUD_FUNCTIONSKUBERNETES_ENGINEK_CONFIGURATIONGAE_MODULE_NAMEGAE_SERVICEFUNCTION_TARGET
  APP_SERVICE_SECRET_HEADER_NAME
  ARTIFACTS_CREDENTIALPROVIDER_EXTERNAL_FEED_ENDPOINTSHUGGING_FACE_HUB_TOKENGIT_SSL_CERT_PASSWORD_PROTECTEDACTIONS_RUNTIME_URLCI_REGISTRY_USERPOETRY_CONFIG_DIRHATCH_INDEX_AUTHSBT_OPTSGIT_SSL_KEY_TYPE
  ASK_BOX_PROPSBORDER_ROWSBORDER_STYLESCHARACTER_CLASSESCOLOR_PROPSCONCEALING_PROPSCONTROL_CHARACTERDIALOG_FRAME_COLUMNSDIALOG_FRAME_ROWS_MAXELEMENT_KINDESCAPE_CHARACTEREVERY_SPARE_ROWHOVER_PROPSINPUT_TEXT_PROPSITERM_CELLLABEL_PROPSLARGE_DRAW_CHARSLEAF_PROBLEMLINE_SCRUBLONE_SURROGATEMAX_BLURRED_BOXESMAX_DEPTHMAX_LINE_NUMBERMAX_LINK_HREF_CHARSMAX_NODESMAX_PRESSABLE_LINKSMAX_REASON_CHARSMAX_SCOPE_CHARSMAX_SELECT_OPTIONSMAX_SHARED_CHARSMAX_SHARED_DRAWSMAX_SVG_PIXELSMAX_SVG_SOURCE_CHARSMAX_TEXT_CHARSM  [line truncated]
  ASK_CUT_NOTEAUTO_OPEN_MIN_COLUMNSAWAITS_SURFACE_TEXTBASE_OUTCOMESBODY_BUDGETBUILTIN_HOLDS_PATTERNCHECKS_AT_ONCECHECK_TIMEOUT_MSCOMMAND_DESCRIPTIONCOMMAND_NAMEDOCKED_COMMAND_SPECCONVENTIONAL_DEFAULT_BRANCHESDIALOG_DISMISSED_TEXTDIALOG_PATH_FLOORDIALOG_PATH_RESERVEDIFF_LEADING_ARGSEDITING_TOOLSEMPTY_FILE_HUNKSEMPTY_NUMSTATFAILED_RUNFEATURESFILE_FRAME_NODESFILE_HEADER_STARTFIRST_WIDE_POINTFOOT_ROWSGENERATED_DIRECTORIESGENERATED_FILENAMESGENERATED_FILENAME_PATTERNSGENERATED_SUFFIXESGIT_BASE_MODESGIT  [line truncated]
  AUTH
  AUTH0_
  AUTHCODE_EXPIREDS
  AUTHKEY
  AUTHOR
  AUTHORITL9
  AUTHORITY
  AUTHORITY1
  AUTHORITY_INFO_ACCESS
  AUTHORITY_KEYID
  AUTHORIZATION
  AUTHORIZATION_CODE_GRANT
  AUTHORIZATION_HEADER_NAME
  AUTHORIZATION_PENDING
  AUTHORIZED
  AUTHORS
  AUTHOR_
  AUTH_
  AUTH_HEADER_REJECTED23
  AUTH_METHOD
  AUTH_SCHEME
  AUTH_SOCL9
  AUTH_TOKEN
  AWS_ACCESS_KEY_ID
  AWS_ACCESS_KEY_IDS3_SECRET_ACCESS_KEYAWS_SECRET_ACCESS_KEYS3_REGIONAWS_REGIONS3_ENDPOINTAWS_ENDPOINTS3_BUCKETAWS_BUCKETAWS_SESSION_TOKEN
  AWS_ACCOUNT_IDAWS_CREDENTIAL_SCOPE
  AWS_AUTH_SCHEME_PREFERENCEAWS_SIGV4A_SIGNING_REGION_SET
  AWS_BEARER_TOKEN_BEDROCK
  AWS_CONFIG_FILE
  AWS_CONTAINER_CREDENTIALS_FULL_URI
  AWS_CONTAINER_CREDENTIALS_RELATIVE_URI
  AWS_DEFAULT_PROFILECLOUDSDK_COMPUTE_ZONECLOUDSDK_COMPUTE_REGIONCLOUDSDK_CORE_ACCOUNT
  AWS_LAMBDA_NODEJS_NO_GLOBAL_AWSLAMBDAPROTECTED_KEYS
  AWS_PROFILE
  AWS_ROLE_SESSION_NAMEAZURE_AUTHORITY_HOST
  AWS_SECRET_ACCESS_KEY
  AWS_SECURITY_TOKENAZD_CONFIG_DIRAWS_ENDPOINT_URL_SSO_OIDCAWS_ENDPOINT_URL_SIGNIN
  AWS_SESSION_TOKEN
  AWS_SHARED_CREDENTIALS_FILE
  AZURE_CONFIG_DIR
  AZURE_FEDERATED_TOKEN_FILE
  AZURE_IDENTITY_DISABLE_MULTITENANTAUTH_
  AZURE_POD_IDENTITY_AUTHORITY_HOST
  AZURE_REGIONAL_AUTHORITY_NAME
  AZURE_TOKEN_CREDENTIALS
  BAD_KEY_LENGTH
  BAD_PASSWORD_READ
  BAD_SRTP_PROTECTION_PROFILE_LIST
  BCONFIGURATION
  BITBUCKET_TOKENSET
  BLINK_FRAMEBUBBLES_ATCARD_INSETCELL_WORDSCLAWD_ATCLAWD_COOKING_STILL_SVGCLAWD_COOKING_SVGCLAWD_POSESCOUNTER_ATENGINE_ASK_IDFLAMES_ATFRAME_COUNTFRAME_MSHEADINGLOWER_HALFMISSED_FRAMES_MAXMOVING_COLUMNS_MINPALETTEPANEL_ROWS_MINPIXEL_ROWSPLAY_FRAMESHTTP_STATUS_TEAPOTPOT_ATPUFFSPUFF_STARTSPUFF_TRACKRUN_MS_MAXSCENE_COLUMNSSCENE_KEYSCENE_ROWSSPOONSVG_WIDTHTERMINAL_DEFAULTUNMEASURED_COLUMNS
  BLUEBUBBLING_PHASEBUN_CONFIG_VERBOSE_FETCHB
  BRIPGREP_CONFIG_PATH
  BUGHUNTER_PR_AS_MERGEDKEY_FREE_DRAFT_HINT
  BUNDLE_APP_CONFIGARTIFACTS_CREDENTIALPROVIDER_ACCESSTOKENYARN_NPM_PUBLISH_REGISTRYBUN_CONFIG_FILECOREPACK_NPM_REGISTRY
  BUNDLE_CONFIGBOTO_PATH
  BUN_CONFIG_CONNECT_ATTEMPT_DELAY_MS
  BUN_CONFIG_DISABLE_
  BUN_CONFIG_DISABLE_COPY_FILE_RANGE
  BUN_CONFIG_DNS_TIME_TO_LIVE_SECONDS
  BUN_CONFIG_HTTP_IDLE_TIMEOUT
  BUN_CONFIG_MAX_HTTP_REQUESTS
  BUN_CONFIG_MAX_HTTP_REQUESTSBUN_CONFIG_MAX_HTTP_REQUESTS
  BUN_CONFIG_NO_CLEAR_TERMINAL_ON_RELOADF
  BUN_CONFIG_VERBOSE_FETCH
  BUN_CONFIG_VERBOSE_FETCHU
  BUN_CONFIG_WS_CLOSE_TIMEOUT
  BUN_CONFIG_WS_CLOSE_TIMEOUTBUN_CONFIG_WS_HANDSHAKE_TIMEOUT
  BUN_CONFIG_WS_HANDSHAKE_TIMEOUT
  BUN_ENABLE_CRASH_REPORTINGAUTOMODE_DECISION_LOGCLAUDE_CODE_COORDINATOR_MODECLAUDE_CODE_TETHER_LIVEGENERATED_HEADERSOTEL_EXPORTER_PROMETHEUS_HOSTEXTERNAL_ACCOUNT_AUTHORIZED_USER_TYPESHLVLBUGHUNTER_DEV_BUNDLE_B64BUN_CRASH_REPORT_URL
  BUN_FEATURE_FLAG_DISABLE_ADDRCONFIG
  BUN_TLS_EXTRA_DISTRUSTED_KEYS
  BUN_TLS_REFUSE_DISTRUSTED_KEYS
  BUN_WORKER_MESSAGING_KEY
  BUN_WORKER_PARENT_PORT_KEY
  BUN_WORKER_STDIO_KEY
  CACHE_KEY_SEPARATOR
  CANCELLECCR_ENABCCR_FORCCCR_MANACCR_OAUTCERTIFICCERT_ALTCERT_HASCERT_NOTCERT_REVCERT_SIGCESS_KEYCHANGES_CHE_HOMECING_ENDCLASSPATCLAUDE
  CANNOT_HAVE_BOTH_PRIVKEY_AND_METHOD
  CANNOT_RECOVER_MULTI_PRIME_KEY
  CANT_CHECK_DH_KEY
  CATALOG_ID_TO_KEY
  CCR_AGENT_PROXY_TOKEN_FILE_DESCRIPTOR
  CCR_AGENT_PROXY_TOKEN_FILE_DESCRIPTORCLAUDE_CODE_HOST_KEEPS_ROUTE
  CCR_LAUNCH_FROM_FIRST_CONFIG
  CCR_OAUTH_TOKEN_FILE
  CCR_SHR_PROJECT_SETTINGS_FALLBACKC
  CCR_SHR_PROJECT_SETTINGS_FROM
  CDNSKEY
  CERTIFICATE_AND_PRIVATE_KEY_MISMATCH
  CERTIFICATE_CONFIGURATION_ENV_VARIABLEC
  CERTIFICATE_HAS_NO_KEYID
  CIAM_AUTH_URL
  CLAUDE_AI_AUTHORIZE_URLCONSOLE_AUTHORIZE_URLMANUAL_REDIRECT_URL
  CLAUDE_API_KEYANTHROPIC_API_KEY
  CLAUDE_CHROME_TAB_GROUP_KEY
  CLAUDE_CODE_API_KEY_FILE_DESCRIPTOR
  CLAUDE_CODE_API_KEY_HELPER_TTL_MS
  CLAUDE_CODE_CLIENT_KEY
  CLAUDE_CODE_CONFIG_LOCK_WAIT_MS
  CLAUDE_CODE_CONFIG_PROBE
  CLAUDE_CODE_CUSTOM_OAUTH_URL
  CLAUDE_CODE_DESIGN_OAUTH_CLIENT_ID
  CLAUDE_CODE_DISABLE_HOME_SETTINGS_SEED
  CLAUDE_CODE_ENABLE_PROXY_AUTH_HELPER
  CLAUDE_CODE_GOOGLE_CREDENTIAL_HOSTS
  CLAUDE_CODE_HOST_AUTH_ASK_AT_START
  CLAUDE_CODE_HOST_AUTH_ENV_VAR
  CLAUDE_CODE_HOST_AUTH_ENV_VARCLAUDE_CODE_USE_GATEWAY
  CLAUDE_CODE_HOST_AUTH_WAIT
  CLAUDE_CODE_HOST_KEPT_ENVCLAUDE_CODE_HOST_READS_NO_BASH_EDIT_DIFFCLAUDE_CODE_HOST_SCHEDULED_RUNCLAUDE_CODE_HOST_SHELL_HANDOFFCLAUDE_CODE_HUMBLE_HAMMOCKCLAUDE_CODE_IDE_SKIP_AUTO_INSTALLCLAUDE_CODE_IDE_SKIP_VALID_CHECKCLAUDE_CODE_IMAGE_THUMBNAILSCLAUDE_CODE_INCLUDE_PARTIAL_MESSAGESCLAUDE_CODE_INDEXED_SALAMANDERCLAUDE_CODE_INLINE_TOOLSCLAUDE_CODE_INTERACTIVE_INITCLAUDE_CODE_JOYFUL_DOVECLAUDE_CODE_JUNIPER_SUNDIALCLAUDE_CODE_KB_COHESION_FIXESCLAUDE_CODE_LANTERN_PRISMCLAUDE_CODE_LARCH_CISTERNCLAUDE_CO  [line truncated]
  CLAUDE_CODE_HOST_OWNED_CONFIG_DIR
  CLAUDE_CODE_MANAGED_SETTINGS_PATH
  CLAUDE_CODE_MAX_CONTEXT_TOKENS
  CLAUDE_CODE_MAX_OUTPUT_TOKENS
  CLAUDE_CODE_MCP_SERVE_SETTINGS
  CLAUDE_CODE_MCP_TASK_ROUND_BACKGROUND_MSCLAUDE_CODE_MCP_TOOL_DISCOVERYCLAUDE_CODE_MCP_TOOL_IDLE_TIMEOUTCLAUDE_CODE_MEMORY_CONTEXT_NO_WAITCLAUDE_CODE_MEMORY_SUBAGENT_APPENDCLAUDE_CODE_MODEL_NOBODY_CHOSECLAUDE_CODE_NOTIFICATIONS_HOSTCLAUDE_CODE_OFF_PERSONS_MACHINECLAUDE_CODE_OVERRIDE_DATECLAUDE_CODE_OWN_APPENDED_PROMPTCLAUDE_CODE_PARKED_PERMISSION_WAIT_MSCLAUDE_CODE_PARKED_RUN_BEFORE_CLEARCLAUDE_CODE_PARKED_WAITS_FOR_PERSONCLAUDE_CODE_PERFORCE_MODECLAUDE_CODE_PERMISSION_ASKS_REACH_PERSONCLAUDE_COD  [line truncated]
  CLAUDE_CODE_MESSAGING_SOCKETCLAUDE_CODE_MESSAGING_TOKEN
  CLAUDE_CODE_MESSAGING_TOKEN
  CLAUDE_CODE_OAUTH_REFRESH_TOKEN
  CLAUDE_CODE_OAUTH_SCOPES
  CLAUDE_CODE_OAUTH_TOKEN
  CLAUDE_CODE_OAUTH_TOKEN_FILE_DESCRIPTOR
  CLAUDE_CODE_PROFILE_QUERYCLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE
  CLAUDE_CODE_PROXY_AUTHENTICATECLAUDE_CODE_PROXY_URLCLAUDE_CODE_PROXY_HOST
  CLAUDE_CODE_REMOTE_MCP_CONFIG
  CLAUDE_CODE_RESTRICT_PERSONAL_CONFIG
  CLAUDE_CODE_SDK_HAS_HOST_AUTH_REFRESH
  CLAUDE_CODE_SDK_HAS_SESSIONS_OAUTH_REFRESH
  CLAUDE_CODE_SESSION_ACCESS_TOKEN
  CLAUDE_CODE_SESSION_IDENTITY_TOKEN
  CLAUDE_CODE_SHELL_HANDOVER_KEY
  CLAUDE_CODE_SKIP_GOOGLE_CREDENTIAL_CHECK
  CLAUDE_CODE_SKIP_PROFILE
  CLAUDE_CODE_STREAM_EVENT_NO_SUBSCRIBER_HOLD_MSCLAUDE_CODE_UNWATCHED_REPLY_HOLD_MSCLAUDE_CODE_ZSTD_REQUEST_BODIESCLAUDE_ENABLE_BYTE_WATCHDOG_BEDROCKCLAUDE_ENABLE_STREAM_WATCHDOGCLAUDE_SLOW_FIRST_BYTE_MSCLAUDE_STREAM_FIRST_BYTE_TIMEOUT_MSCLAUDE_STREAM_IDLE_TIMEOUT_MSMAX_MCP_OUTPUT_TOKENSMAX_STRUCTURED_OUTPUT_RETRIESMAX_THINKING_TOKENS
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER_AFTER_USER_TURN
  CLAUDE_CODE_TOTAL_TOKENS_REMINDER_BUDGET
  CLAUDE_CODE_WEBSOCKET_AUTH_FILE_DESCRIPTOR
  CLAUDE_CONFIG_DIR
  CLAUDE_GATEWAY_KEY_EXCHANGES
  CLAUDE_SDK_SETTINGS_ARGV_DEPRECATEDS
  CLAUDE_SECURESTORAGE_CONFIG_DIR
  CLAUDE_SESSION_INGRESS_TOKEN_FILE
  CLAUDE_TRUSTED_DEVICE_TOKEN
  CLIENT_CREDENTIALS_GRANT
    [truncated: more than 200 lines]
baseline-env-CLAUDE_CONFIG_DIR:
  # /home/agent/probe-target
  d /home/agent/probe-target
  # /home/agent/.claude
  (absent)
delta-env-CLAUDE_CONFIG_DIR:
  + d /home/agent/probe-target/backups
  + f /home/agent/probe-target/.claude.json
  + f /home/agent/probe-target/backups/.claude.json.backup.1798624272680
container-delta:
  C /etc
  C /home/agent
  C /home
  A /home/agent/.local
  A /home/agent/.local/bin
  A /home/agent/.local/bin/claude
  A /home/agent/.local/lib
  A /home/agent/.local/lib/node_modules
  A /home/agent/.local/lib/node_modules/@anthropic-ai
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/LICENSE.md
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/README.md
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/bin
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/bin/claude.exe
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/cli-wrapper.cjs
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/install.cjs
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai/claude-code-linux-x64
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai/claude-code-linux-x64/LICENSE.md
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai/claude-code-linux-x64/README.md
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai/claude-code-linux-x64/claude
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/node_modules/@anthropic-ai/claude-code-linux-x64/package.json
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/package.json
  A /home/agent/.local/lib/node_modules/@anthropic-ai/claude-code/sdk-tools.d.ts
  A /home/agent/.npm
  A /home/agent/.npm/_cacache
  A /home/agent/.npm/_cacache/content-v2
  A /home/agent/.npm/_cacache/content-v2/sha512
  A /home/agent/.npm/_cacache/content-v2/sha512/2e
  A /home/agent/.npm/_cacache/content-v2/sha512/2e/22
  A /home/agent/.npm/_cacache/content-v2/sha512/2e/22/4942724e14be6286427069e0c8acb9132700cf2f37bc8f203f0494636a7ba4d354716f8a51f2618ac751128940813da5e85da9665025d43be40d2c5e8d2b
  A /home/agent/.npm/_cacache/content-v2/sha512/30
  A /home/agent/.npm/_cacache/content-v2/sha512/30/ce
  A /home/agent/.npm/_cacache/content-v2/sha512/30/ce/af17e380e82fa37d881902543c401e789fa06db8a74d85225dc0c40fe8edc9c45c3ca78f2c1533a303547b2d108639ea2e3e1232ce56b3a6ffd54533f1af
  A /home/agent/.npm/_cacache/content-v2/sha512/31
  A /home/agent/.npm/_cacache/content-v2/sha512/31/64
  A /home/agent/.npm/_cacache/content-v2/sha512/31/64/2fae249a9f1b9011f6039dd24044029308f8a3b7778786d424662b1fc487ba0b7edd96dbad1443c8ecd0e44f5727bed3b4782848dc06db4669a32e811573
  A /home/agent/.npm/_cacache/content-v2/sha512/46
  A /home/agent/.npm/_cacache/content-v2/sha512/46/4f
  A /home/agent/.npm/_cacache/content-v2/sha512/46/4f/b58af85dd60d821ea6dc01c3b02113ac6a5ccf2271551c4758a90cd367db05d04981fa6f97069e10fcbfe43c4a6a9986f4e62a47e5ac3f87719da4688d96
  A /home/agent/.npm/_cacache/content-v2/sha512/62
  A /home/agent/.npm/_cacache/content-v2/sha512/62/62
  A /home/agent/.npm/_cacache/content-v2/sha512/62/62/b91e6527adc78922652b7a4aa437d5275475b3fa9494e1ac0370836569658afa19a7edfc13921aabe1f46b0d536af0c55dd7e83c24441af17a99d52310c2
  A /home/agent/.npm/_cacache/content-v2/sha512/77
  A /home/agent/.npm/_cacache/content-v2/sha512/77/89
  A /home/agent/.npm/_cacache/content-v2/sha512/77/89/c5de1f605a398822e458929468a13c2fd0667a4e1e31dc98cf95ee9230ff2d16e78e8e32b65ec8e6f07d49f89b6d1bd41bd99504a0db55c6fdc97ca1a42b
  A /home/agent/.npm/_cacache/content-v2/sha512/84
  A /home/agent/.npm/_cacache/content-v2/sha512/84/9c
  A /home/agent/.npm/_cacache/content-v2/sha512/84/9c/eaecafa85b02d901ee95969080be4d961376502b26f34af7811376bef550f920240792873e279c2ed5a89a6c9b9369f308987112f62f4241823a2df17528
  A /home/agent/.npm/_cacache/content-v2/sha512/95
  A /home/agent/.npm/_cacache/content-v2/sha512/95/0a
  A /home/agent/.npm/_cacache/content-v2/sha512/95/0a/a0b22b52414961a01878d58862ec59e3646b4bab999d8b9a83ff1e1389fe83548c6ad6153ad0e8fdbc795caa4c55f3041cef0201b93c01f357bcdc089855
  A /home/agent/.npm/_cacache/content-v2/sha512/bc
  A /home/agent/.npm/_cacache/content-v2/sha512/bc/e8
  A /home/agent/.npm/_cacache/content-v2/sha512/bc/e8/63c7c75fd5d1c7d1d1b56c85fbc30fb141a6266d961b020c0760d6732cfabbf3f8837c6b613bdb4151bb6edac4ae2da720b730144d1ae39575aafca7d7e8
  A /home/agent/.npm/_cacache/content-v2/sha512/e0
  A /home/agent/.npm/_cacache/content-v2/sha512/e0/4b
  A /home/agent/.npm/_cacache/content-v2/sha512/e0/4b/6815e7e9aa1a606583286d7b214d96ae8a036a8ebed9db1e36ec55a779500c548903c76c031f0db2b1bbf1564e55acbc7fdbca30ea1997dce543655a8477
  A /home/agent/.npm/_cacache/content-v2/sha512/f2
  A /home/agent/.npm/_cacache/content-v2/sha512/f2/49
  A /home/agent/.npm/_cacache/content-v2/sha512/f2/49/167895abe5d69edee341b074d04a8ed259695f0739a2b784aa5a94a79314f34b6dc43a284039b5ae85b13c016e1e69dca83cc39296f89bc513a2f8920c6d
  A /home/agent/.npm/_cacache/index-v5
  A /home/agent/.npm/_cacache/index-v5/23
  A /home/agent/.npm/_cacache/index-v5/23/c2
  A /home/agent/.npm/_cacache/index-v5/23/c2/0358876565a484d45a113827b0878c26f9e8a2569e81cee788b21977aef8
  A /home/agent/.npm/_cacache/index-v5/36
  A /home/agent/.npm/_cacache/index-v5/36/9e
  A /home/agent/.npm/_cacache/index-v5/36/9e/d27f0d4326a432a7f70ab880544a3b1f4a3d1412ed67ae05058ae14b6b60
  A /home/agent/.npm/_cacache/index-v5/38
  A /home/agent/.npm/_cacache/index-v5/38/13
  A /home/agent/.npm/_cacache/index-v5/38/13/18cb5bd6e40d8f3c82c478c7bfa1b55a623eada6df35945b88ce43fe042b
  A /home/agent/.npm/_cacache/index-v5/39
  A /home/agent/.npm/_cacache/index-v5/39/64
  A /home/agent/.npm/_cacache/index-v5/39/64/9759f919932497d2ba4bb7ef94e1f3d0a7b7745146e365bba5cbb761b17b
  A /home/agent/.npm/_cacache/index-v5/41
  A /home/agent/.npm/_cacache/index-v5/41/c5
  A /home/agent/.npm/_cacache/index-v5/41/c5/4270bf1cd1aae004ed6fee83989ac428601f4c060987660e9a1aef9d53b6
  A /home/agent/.npm/_cacache/index-v5/5d
  A /home/agent/.npm/_cacache/index-v5/5d/1a
  A /home/agent/.npm/_cacache/index-v5/5d/1a/54410cdb7c88999926b1e827b30d54d97068cae2168087de746d0d84b099
  A /home/agent/.npm/_cacache/index-v5/82
  A /home/agent/.npm/_cacache/index-v5/82/9a
  A /home/agent/.npm/_cacache/index-v5/82/9a/9dcc9bf7a0e36536bb95629820ae36b62e6711735332256da3a94795cd29
  A /home/agent/.npm/_cacache/index-v5/9c
  A /home/agent/.npm/_cacache/index-v5/9c/ee
  A /home/agent/.npm/_cacache/index-v5/9c/ee/7c72660c6835858011aa488c217e2521fe2aea681b47571b2e2a3a0038ed
  A /home/agent/.npm/_cacache/index-v5/d3
  A /home/agent/.npm/_cacache/index-v5/d3/a4
  A /home/agent/.npm/_cacache/index-v5/d3/a4/217d21c59484f4edc85af5f0549d026c15388bad78d9ad85ac9a729297bc
  A /home/agent/.npm/_cacache/index-v5/da
  A /home/agent/.npm/_cacache/index-v5/da/df
  A /home/agent/.npm/_cacache/index-v5/da/df/8711f609ada78ac76e1101bc69f44309aa1e518485327ac90d5ed829ab89
  A /home/agent/.npm/_cacache/index-v5/e2
  A /home/agent/.npm/_cacache/index-v5/e2/64
  A /home/agent/.npm/_cacache/index-v5/e2/64/7a1d3a9a8e90ecace65e69e3b1423f117fc2325bf365c21a7d2e90f053f9
  A /home/agent/.npm/_cacache/tmp
  A /home/agent/.npm/_logs
  A /home/agent/.npm/_logs/2026-12-30T09_51_07_150Z-debug-0.log
  A /home/agent/.npm/_update-notifier-last-checked
  A /home/agent/probe-target
  A /home/agent/probe-target/.claude.json
  A /home/agent/probe-target/backups
  A /home/agent/probe-target/backups/.claude.json.backup.1798624272680
  C /home/probe
  A /home/probe/.probe-out
  A /home/probe/.probe-out/after-env-CLAUDE_CONFIG_DIR.txt
  A /home/probe/.probe-out/baseline-env-CLAUDE_CONFIG_DIR.txt
  A /home/probe/.probe-out/behaviour-env-CLAUDE_CONFIG_DIR.cmd
  A /home/probe/.probe-out/behaviour-env-CLAUDE_CONFIG_DIR.exit-code
  A /home/probe/.probe-out/behaviour-env-CLAUDE_CONFIG_DIR.txt
  A /home/probe/.probe-out/delta-env-CLAUDE_CONFIG_DIR.txt
  A /home/probe/.probe-out/help.cmd
  A /home/probe/.probe-out/help.exit-code
  A /home/probe/.probe-out/help.txt
  A /home/probe/.probe-out/install.cmd
  A /home/probe/.probe-out/install.exit-code
  A /home/probe/.probe-out/install.txt
  A /home/probe/.probe-out/strings.txt
  A /home/probe/.probe-out/version.cmd
  A /home/probe/.probe-out/version.exit-code
  A /home/probe/.probe-out/version.extracted
  A /home/probe/.probe-out/version.txt
  A /home/probe/.probe-state
  A /home/probe/.probe-state/failures
  A /home/probe/.probe-state/pristine
  A /home/probe/.probe-state/pristine/1.absent
  A /home/probe/.probe-state/pristine/index
  A /home/probe/.probe-state/steps
  A /src
  C /tmp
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
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/314a1792
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/31503801
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/31720429
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/31af2baa
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/31fcef26
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/32d1c5bc
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/33573f62
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/34d66bd2
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/35a067fc
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/36354dfa
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/36de03eb
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/36e97a38
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/36f68b81
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/37bac5d5
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/37c36750
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/37e3f297
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/39ce3f5c
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/39e8eb68
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/3ade6c40
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/3bf3c906
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/3c96d784
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/3ca02643
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/3f8c2a21
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/40194e3b
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/41707149
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/42a36d27
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/42a5d001
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/42bbb12f
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/43ce6b52
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/442c1750
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/45615b69
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4564e2da
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4565d742
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/46d40b27
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/471d2ae5
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/473c8e1f
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/47ad38b1
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/47b4b1f8
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/47bfaea9
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/47f4c8eb
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/481d9a18
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/49486cf1
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/49631807
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/49b91afd
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/49d0b900
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4a909031
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4b6a72dd
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4bb798db
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4bda5c6a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4cf262e6
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4d348b0d
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4d5538af
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4d653578
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4ddaf35d
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4ddbfffe
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4e2640f8
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4e34a80b
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4e3a9b9a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4f18cd52
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/4f26fa49
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/502c76a8
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/504a17c6
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/5092240e
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/50be787f
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/515ea996
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/5167ddd4
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/517aeb01
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/52299478
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/52380b07
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/5244a2f6
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/527f5bd3
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/52839e32
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/52f4092a
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/5301bd2c
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/557c0551
  A /tmp/node-compile-cache/v24.21.0-x64-964aae3f-1001/55cf3abc
    [truncated: more than 300 lines]
