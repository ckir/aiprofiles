custody: ci
run-id: 46489228396
run-url: https://github.com/ckir/aiprofiles/actions/runs/46489228396
harness-commit: dd5a3a722cbfd198ac9a91f940dab9242826d111
---
install:
  sh -c curl -fsSL 'https://cli.kiro.dev/install' | bash
exit-codes:
  install 0
  version 0
  help 0
  behaviour-env-KIRO_HOME 0
probe-exit: 0
version:
  kiro-cli 3.8.0
version-extracted: 3.8.0
help:
  
  Usage: kiro-cli [OPTIONS] [COMMAND]
  
  Commands:
    agent         Manage agents
    chat          AI assistant in your terminal
    login         Log in to Kiro
    logout        Log out of Kiro
    whoami        Print info about the current login session
    profile       Show the profile associated with this idc user
    settings      Customize appearance & behavior
    diagnostic    Run diagnostic tests
    issue         Create a new Github issue
    crew          Launch Kiro Crew, installing it if it is not already installed
    mcp           Model Context Protocol (MCP)
    powers        Manage Powers (install and uninstall plugins)
    update        Check for and install updates
    integrations  Manage system integrations
    help          Print this message or the help of the given subcommand(s)
  
  Options:
    -v, --verbose...              Increase logging verbosity
        --agent <AGENT>           Launch chat with the given agent, shorthand for chat --agent
        --tui                     Launch chat in TUI mode
        --legacy-ui               Launch chat in legacy UI mode [aliases: --classic]
        --v3                      Launch the next generation Kiro agent (v3), the default for
                                  interactive chat where it can run
        --v2                      Use the V2 agent engine
    -r, --resume                  Resume the most recent conversation from this directory
        --resume-id <SESSION_ID>  Resume a specific conversation by session ID
        --resume-picker           Interactively select a conversation to resume from this directory
                                  [aliases: --list]
        --cloud                   Run this session in a cloud sandbox, shorthand for chat --cloud
        --repo <REPO>             Repository to open in a cloud session, shorthand for chat --repo
    -h, --help                    Print help
    -V, --version                 Print version
strings:
  # /home/agent/.local/bin/kiro-cli -> /home/agent/.local/bin/kiro-cli
  # scanned 1 file(s), 217884744 byte(s) under /home/agent/.local/bin
  documented KIRO_API_KEY: present
  documented KIRO_HOME: present
  documented AWS_ACCESS_KEY_ID: present
  documented AWS_PROFILE: present
  #
  # variable-shaped tokens that name a credential or a location, documented or not
  AHOMEPATH
  API_KEYEXTERNAL_IDP
  AUTH
  AUTHORITY
  AUTHORITY1
  AUTHORIZATION_ENDPOINTT
  AUTH_METHODA
  AWS_ACCESS_KEY_IDAWS_SECRET_ACCESS_KEYAWS_SESSION_TOKENAWS_ACCOUNT_IDE
  AWS_AUTH_SCHEME_PREFERENCE
  AWS_CONFIG_FILEAWS_SHARED_CREDENTIALS_FILE
  AWS_CONTAINER_AUTHORIZATION_TOKEN_FILEAWS_CONTAINER_AUTHORIZATION_TOKENECS
  AWS_CONTAINER_CREDENTIALS_RELATIVE_URIAWS_CONTAINER_CREDENTIALS_FULL_URI
  AWS_IGNORE_CONFIGURED_ENDPOINT_URLS
  AWS_PROFILE
  AWS_WEB_IDENTITY_TOKEN_FILEAWS_ROLE_ARNAWS_ROLE_SESSION_NAMEAWS_ROLE_ARN
  CLIENT_EARLY_TRAFFIC_SECRETCLIENT_HANDSHAKE_TRAFFIC_SECRETSERVER_HANDSHAKE_TRAFFIC_SECRETCLIENT_TRAFFIC_SECRET_0SERVER_TRAFFIC_SECRET_0EXPORTER_SECRET
  COMPACTION_REQUIRED_FOR_MODEL_HANDOFFMAX_TOKENSMODEL_CONTEXT_WINDOW_EXCEEDEDPAUSE_TURNUNKNOWNBIOCYBERFRONTIER_LLMREASONING_EXTRACTION
  CONFIG
  CREDIT_CONSUMPTITOOL_CONFIG_MISSDOCUMENT_PASSWORTYPE
  DEFAULT_FOREIGN_KEYS
  DISALLOWED_FILE_TYPEDOCUMENT_COUNT_EXCEEDEDDOCUMENT_DUPLICATE_NAMEDOCUMENT_MAXIMUM_PAGES_EXCEEDEDDOCUMENT_MODEL_NOT_SUPPORTEDDOCUMENT_PASSWORD_PROTECTEDDOCUMENT_SIZE_EXCEEDEDIMAGE_COUNT_EXCEEDEDIMAGE_DIMENSION_EXCEEDEDIMAGE_FORMAT_UNSUPPORTEDIMAGE_MIME_MISMATCHIMAGE_SIZE_EXCEEDEDINVALID_CONVERSATION_IDINVALID_DOCUMENT_NAMEINVALID_KMS_GRANTPROMPT_TOO_LONGREQUEST_BODY_INVALIDREQUEST_BODY_INVALID_JSONTHINKING_SIGNATURE_INVALIDTOOL_CONFIG_MISSINGTOOL_DUPLICATETOOL_SCHEMA_INVALIDTOOL_USE_RESULT_MISMA  [line truncated]
  DKEY
  DOIFAUTH
  EC_KEY
  EC_KEY_
  EPERMENOENTESRCHEINTREIOENXIOE2BIGENOEXECEBADFECHILDEAGAINENOMEMEACCESEFAULTENOTBLKEBUSYEEXISTEXDEVENODEVENOTDIREISDIREINVALENFILEEMFILEENOTTYETXTBSYEFBIGENOSPCESPIPEEROFSEMLINKEPIPEERANGEEDEADLKENAMETOOLONGENOLCKENOSYSENOTEMPTYELOOPENOMSGEIDRMECHRNGEL3HLTEL3RSTELNRNGEUNATCHENOCSIEL2HLTEBADEEBADREXFULLENOANOEBADRQCEBADSLTEBFONTENOSTRENODATAETIMEENOSRENONETENOPKGEREMOTEENOLINKESRMNTECOMMEPROTOEMULTIHOPEDOTDOTEBADMSGEOVERFLOWEBADFDEREMCHGELIBACCELIBBADELIBSCNELIBMAXEILSEQEUSERSEDESTADDRREQEPROTOTY  [line truncated]
  EPERMENOENTESRCHEINTREIOENXIOE2BIGENOEXECEBADFECHILDEAGAINENOMEMEACCESEFAULTENOTBLKEBUSYEEXISTEXDEVENODEVENOTDIREISDIREINVALENFILEEMFILEENOTTYETXTBSYEFBIGENOSPCESPIPEEROFSEMLINKEPIPEERANGEEDEADLKENAMETOOLONGENOLCKENOSYSENOTEMPTYELOOPENOMSGEIDRMECHRNGEL3HLTEL3RSTELNRNGEUNATCHENOCSIEL2HLTEBADEEBADREXFULLENOANOEBADRQCEBADSLTEBFONTENOSTRENODATAETIMEENOSRENONETENOPKGEREMOTEENOLINKESRMNTECOMMEPROTOEMULTIHOPEDOTDOTEBADMSGEOVERFLOWEBADFDEREMCHGELIBACCELIBBADELIBSCNELIBMAXEILSEQEUSERSEDESTADDRREQEPROTOTY  [line truncated]
  EVP_PKEY
  EVP_PKEY_
  EXTERNAL_IDPAPI_KEY
  EXTERNAL_IDPAPI_KEYS
  GIT_CONFIG
  GIT_CONFIG_COUNT
  GIT_CONFIG_GLOBAL
  GIT_CONFIG_PARAMETERS
  GIT_CONFIG_SYSTEM
  HOME
  HOMEARGS
  HOMEBREW_PREFIXHOMEBREW_CASKROOM
  HOMEPATH
  HOME_EXPANSION_FAILURE_WARNING
  KEY7
  KEYCERTIFICATE
  KEYE
  KEYEC
  KEYL
  KEYPRIVATE
  KEYRSA
  KEYVALUED
  KEY_SENTVAL
  KIRO_AGENT_CONFIG_DIR
  KIRO_API_KEY
  KIRO_API_KEYU
  KIRO_AUTH_PORTAL_URL
  KIRO_DATA_DIR
  KIRO_DEFAULT_SETTINGS
  KIRO_HOME
  KIRO_REMOTE_SESSIONS_ENDPOINTCLOUD_CONFIG_ENDPOINTKIRO_PARENTQ_SET_PARENTKIRO_SET_PARENTQ_SET_PARENT_CHECKKIRO_SET_PARENT_CHECKQ_TERMKIRO_TERMQ_LOG_LEVELQ_ZDOTDIRKIRO_ZDOTDIRPROCESS_LAUNCHED_BY_QPROCESS_LAUNCHED_BY_KIROQ_SHELLKIRO_SHELLQ_DEBUG_SHELLQ_USING_ZSH_AUTOSUGGESTIONSKIRO_USING_ZSH_AUTOSUGGESTIONSQ_BUNDLE_METADATA_PATHKIRO_BUNDLE_METADATA_PATHQ_CLI_CLIENT_APPLICATIONQ_SHOW_CONTINUATION_IDSKIRO_SHOW_CONTINUATION_IDSQ_MOCK_CHAT_RESPONSEKIRO_MOCK_CHAT_RESPONSEQ_DISABLE_TRUECOLORKIRO_DISABLE  [line truncated]
  KIRO_TEST_POLICY_HOMEOSC7577_TOKENKIRO_PROGRAM_RESUME_PIDQ_CLI_CLIENT_APPLICATIONQ_MOCK_CHAT_RESPONSEKIRO_MOCK_CHAT_RESPONSEQ_DISABLE_TELEMETRYKIRO_DISABLE_TELEMETRYKIRO_DISABLE_TOOLKIT_TELEMETRYQ_TELEMETRY_CLIENT_IDKIRO_TELEMETRY_CLIENT_IDKIRO_TELEMETRY_OTELKIRO_TELEMETRY_OTLP_ENDPOINTKIRO_TELEMETRY_EXPLICIT_HISTOGRAMSKIRO_TEST_MODEKIRO_TEST_DROP_FIRST_END_TURNKIRO_TEST_LIVE_APIKIRO_TEST_DB_PATHKIRO_HOMEKIRO_DEFAULT_SETTINGSKIRO_DEFAULT_SETTINGS_SKIP_OWNER_CHECKKIRO_API_KEYASBX_KIRO_MANDATORY_M  [line truncated]
  KIRO_TEST_SESSIONS_DIRHOME
  KIRO_TEST_SETTINGS_PATH
  KIRO_TUI_TELEMETRY_KEY_FILE
  L_CONFIG_MISSING
  MAX_TOKENS
  MCP_AUTH_REFRESH_FAILEDMCP_AUTH_REAUTH_FAILED
  MODULENAMESPACEPACKAGECLASSMETHODFIELDCONSTRUCTORINTERFACESTRINGNUMBERBOOLEANARRAYOBJECTKEYENUM_MEMBERSTRUCTEVENTTYPE_PARAMETERERRORWARNINGLOGSNIPPETVALUEKEYWORDCOLORREFERENCEFOLDER
  NPM_CONFIG_REGISTRY
  OAUTH_CLIENT_IDK
  OAUTH_MODEH
  PYTHONHOME
  REINDEXEDESCAPEACHECKEYBEFOREIGNOREGEXPLAINSTEADDATABASELECTABLEFTHENDEFERRABLELSEXCLUDELETEMPORARYISNULLSAVEPOINTERSECTIESNOTNULLIKEXCEPTRANSACTIONATURALTERAISEXCLUSIVEXISTSCONSTRAINTOFFSETRIGGERANGENERATEDETACHAVINGLOBEGINNEREFERENCESUNIQUERYWITHOUTERELEASEATTACHBETWEENOTHINGROUPSCASCADEFAULTCASECOLLATECREATECURRENT_DATEIMMEDIATEJOINSERTMATCHPLANALYZEPRAGMATERIALIZEDEFERREDISTINCTUPDATEVALUESVIRTUALWAYSWHENWHERECURSIVEABORTAFTERENAMEANDROPARTITIONAUTOINCREMENTCASTCOLUMNCOMMITCONFLICTCROSSCURRE  [line truncated]
  REQUESTECHCONFIG
  SECRET_ACCESS_KEY
  SETTINGS
  SETTINGS_TIMEOUT
  TOKENC
  TOKENH
  TOKENIZERS_PARALLELISM
  TOKEN_ENDPOINTT
  UNAUTHORIZED_CUSTOMIZATION_RESOURCE_ACCESSUNAUTHORIZED_WORKSPACE_CONTEXT_FEATURE_ACCESS
  UNAUTHORIZED_CUSTOMIZATION_RESOURCE_ACCESSUNAUTHORIZED_WORKSPACE_CONTEXT_FEATURE_ACCESSS
  URLXDG_CONFIG_HOME
  USERPROFILEHOMEDRIVEHOMEDRIVE
  XAUTHORITY
  XDG_CONFIG_HOME
  XDG_RUNTIME_DIRXDG_DATA_HOME
baseline-env-KIRO_HOME:
  # /home/agent/probe-target
  d /home/agent/probe-target
  # /home/agent/.kiro
  (absent)
  # /home/agent/.local/share/kiro-cli
  (absent)
delta-env-KIRO_HOME:
  + d /home/agent/.local/share/kiro-cli
  + d /home/agent/.local/share/kiro-cli/run-receipts
  + d /home/agent/probe-target/settings
  + f /home/agent/.local/share/kiro-cli/data.sqlite3
  + f /home/agent/.local/share/kiro-cli/run-receipts/.reaper.lock
  + f /home/agent/.local/share/kiro-cli/telemetry-export-drops.lock
  + f /home/agent/probe-target/settings/cli.json
  + f /home/agent/probe-target/settings/cli.json.lock
  - (absent)
container-delta:
  C /etc
  C /home/agent
  C /home
  A /home/agent/.local
  A /home/agent/.local/bin
  A /home/agent/.local/bin/kiro-cli
  A /home/agent/.local/share
  A /home/agent/.local/share/kiro-cli
  A /home/agent/.local/share/kiro-cli/data.sqlite3
  A /home/agent/.local/share/kiro-cli/run-receipts
  A /home/agent/.local/share/kiro-cli/run-receipts/.reaper.lock
  A /home/agent/.local/share/kiro-cli/telemetry-export-drops.lock
  A /home/agent/probe-target
  A /home/agent/probe-target/settings
  A /home/agent/probe-target/settings/cli.json
  A /home/agent/probe-target/settings/cli.json.lock
  C /home/probe
  A /home/probe/.probe-out
  A /home/probe/.probe-out/after-env-KIRO_HOME.txt
  A /home/probe/.probe-out/baseline-env-KIRO_HOME.txt
  A /home/probe/.probe-out/behaviour-env-KIRO_HOME.cmd
  A /home/probe/.probe-out/behaviour-env-KIRO_HOME.exit-code
  A /home/probe/.probe-out/behaviour-env-KIRO_HOME.txt
  A /home/probe/.probe-out/delta-env-KIRO_HOME.txt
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
  A /home/probe/.probe-state/pristine/2.absent
  A /home/probe/.probe-state/pristine/index
  A /home/probe/.probe-state/steps
  A /src
  C /tmp
