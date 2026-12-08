custody: ci
run-id: 47893534232
run-url: https://github.com/ckir/aiprofiles/actions/runs/47893534232
harness-commit: 0b5801b0d106438b167774ef0e3702c38e99e2f6
---
install:
  npm install --global @github/copilot
exit-codes:
  install 0
  version 0
  help 0
  behaviour-env-COPILOT_HOME 0
probe-exit: 0
version:
  GitHub Copilot CLI 1.0.122.
  Run 'copilot update' to check for updates.
version-extracted: 1.0.122
help:
  Usage: copilot [OPTIONS] [COMMAND]
  
  GitHub Copilot CLI - An AI-powered coding assistant.
  
  Start an interactive session to chat with Copilot, or use -p/--prompt for
  non-interactive scripting. Copilot can edit files, run shell commands, search
  your codebase, and more — all with configurable permissions.
  
  Run `copilot <command> --help` for details on any subcommand.
  
  Commands:
    app          Open the GitHub Copilot app
    login        Authenticate with Copilot
    help         Display help information
    init         Initialize Copilot instructions
    config       Manage configuration settings
    update       Download the latest version
    version      Display version information
    workflow     Run dynamic workflows
    sessions     Manage saved sessions
    memories     Manage memories
    plugin       Manage plugins
    mcp          Manage MCP servers
    skill        Manage skills
    instruction  Inspect instruction sources
    lsp          Inspect language server configuration
    sandbox      Manage command sandboxing
    completion   Generate a shell completion script
  
  Options:
        --acp
            Start as Agent Client Protocol server
        --add-dir <directory>
            Allow file access to a directory and load its .github/skills
            and .github/agents as trusted configuration (can be used
            multiple times). A relative path resolves against the
            session working directory (the --resume/--worktree/-C
            directory), whatever order the options appear in
        --add-github-mcp-tool <tool>
            Add a tool to enable for the GitHub MCP server instead of
            the default CLI subset (can be used multiple times). Use "*"
            for all tools.
        --add-github-mcp-toolset <toolset>
            Add a toolset to enable for the GitHub MCP server in addition
            to the default CLI subset (can be used multiple times). Use
            "default" for the server's default toolsets or "all" for all
            toolsets.
        --additional-mcp-config <json>
            Additional MCP servers configuration as JSON string or file
            path (prefix with @) (can be used multiple times; augments
            config from ~/.copilot/mcp-config.json for this session). A
            relative @ path resolves against the session working
            directory (the --resume/--worktree/-C directory) and a
            leading ~/ expands to your home directory
        --agent <agent>
            Specify a custom agent to use
        --allow-all
            Enable all permissions (equivalent to --allow-all-tools
            --allow-all-paths --allow-all-urls)
        --allow-all-mcp-server-instructions
            Include initialization instructions from all MCP servers in
            the system prompt instead of only allowlisted servers
        --allow-all-paths
            Disable file path verification and allow access to any path
        --allow-all-tools
            Allow all tools to run automatically without confirmation.
            Non-interactive mode cannot ask, so it denies tool requests
            that no allow rule (or `--assisted-approval`) approves.
            Run `copilot help environment` for what COPILOT_ALLOW_ALL
            accepts and what exact "true" grants [env: COPILOT_ALLOW_ALL=]
        --allow-all-urls
            Allow access to all URLs without confirmation
        --allow-tool [<tools>...]
            Tools the CLI has permission to use; will not prompt for
            permission. Takes rules like 'shell(npm:*)' for every npm
            command or 'write' for all file edits. Rules last for this
            run. Run `copilot help permissions` for the rule syntax
        --allow-url [<urls>...]
            Allow access to specific URLs or domains
        --assisted-approval
            Review tool permission requests with the assisted-approval
            safety judge instead of approving them outright. The judge
            is probabilistic and not a security boundary. Equivalent
            to the `assisted` mode of /permissions. Takes precedence
            over --allow-all-tools when the judge engages. Ignored, with
            a warning, when managed policy blocks it.
            (env: COPILOT_ASSISTED_APPROVAL)
        --attachment <path>
            Attach a file (image or native document) to the initial
            prompt; only valid in non-interactive mode (can be used
            multiple times)
        --auto-tier <preference>
            Set the Auto routing profile by its exact advertised ID
            (validated against the available catalog)
        --autopilot
            Start in autopilot mode
        --available-tools [<tools>...]
            Only these tools will be available to the model
        --banner
            Show the startup banner
        --bash-env [<value>]
            Enable BASH_ENV support for bash shells (on|off)
        --blind
            Blind model evaluation: hide model identity and usage details
            for this launch (requires --model). Disables the Sessions sidebar.
    -C <directory>
            Change working directory before doing anything else
        --choice <value>
            Allowed answer for --decision choice (repeat at least twice)
        --connect [<sessionId>]
            Connect directly to a remote session (optionally specify
            session ID or task ID)
        --context <tier>
            Set the context window tier (overrides persisted setting) [possible values: default, long_context]
        --continue
            Resume the most recent session
        --decision <kind>
            Use one-shot decision inference instead of the agent loop
            (requires -p/--prompt and DECISIONS_API opt-in via
            COPILOT_CLI_ENABLED_FEATURE_FLAGS; piped stdin is context).
            Refusals exit with a nonzero status. [possible values: boolean, choice]
        --deny-tool [<tools>...]
            Tools the CLI does not have permission to use; will not
            prompt for permission. Takes rules like 'shell(git push)'
            or 'write(.env)'. Deny rules win over every allow, even
            --allow-all and --yolo. Run `copilot help permissions`
            for the rule syntax
        --deny-url [<urls>...]
            Deny access to specific URLs or domains, takes precedence
            over --allow-url
        --disable-builtin-mcps
            Disable all built-in MCP servers (currently:
            github-mcp-server, githubiq)
        --disable-client-telemetry
            Disable Copilot-owned GitHub and Entra telemetry
            (does not affect OpenTelemetry or server-side telemetry)
        --disable-mcp-server <server-name>
            Disable an MCP server by name (case-insensitive; exact matches take precedence; repeatable)
        --disallow-temp-dir
            Prevent automatic access to the system temporary directory (and your /tmp files on macOS)
        --dynamic-retrieval <category=on|off>
            Enable or disable embeddings-based dynamic retrieval per
            category and persist the choice (category: skills).
            Repeatable, e.g. --dynamic-retrieval skills=off
        --enable-all-github-mcp-tools
            Enable all GitHub MCP server tools instead of the default
            CLI subset. Overrides --add-github-mcp-toolset and
            --add-github-mcp-tool options.
        --enable-mcp-server <server-name>
            Enable an MCP server disabled in settings for this run only;
            nothing is persisted (can be used multiple times)
        --enable-memory
            Enable memory in prompt mode (disabled by default)
        --excluded-tools [<tools>...]
            These tools will not be available to the model
        --experimental
            Enable experimental features
        --extension-preload <file>
            Load a trusted Node.js module into every extension process
            before the extension. Use an absolute .cjs or .mjs file path.
            Repeatable in load order. Granted read-only sandbox access.
        --extension-sdk-path <directory>
            Override the bundled @microsoft/copilot-sdk injected into
            extension subprocesses with a local `copilot-sdk/` folder.
            Invalid paths fall back to the bundled SDK.
        --fleet
            Run the prompt in fleet mode (parallel subagent
            orchestration); combine with -i, -p, or piped stdin
    -h, --help
            Print help
    -i, --interactive <prompt>
            Start interactive mode and automatically execute this prompt
        --log-dir <directory>
            Set log file directory (default: ~/.copilot/logs/)
        --log-level <level>
            Set the log level [possible values: none, error, warning, info, debug, all, default]
        --max-ai-credits <credits>
            Set max AI credits for this session
        --max-autopilot-continues <count>
            Maximum number of continuation messages in autopilot mode [default: 5]
        --mcp-github-auth <server=origin>
            Send the signed-in GitHub account credential only to this
            explicit --additional-mcp-config server and approved origin.
            HTTPS is required except for literal loopback HTTP. Never
            put a token in this argument. Can be used multiple times.
        --mode <mode>
            Set the initial agent mode [possible values: interactive, plan, autopilot]
        --model <model>
            Set the AI model to use (use 'auto' to let Copilot pick
            automatically)
        --mouse [<value>]
            Enable mouse support in alt screen mode (on|off)
    -n, --name <name>
            Set a name for the new session
        --no-ask-user
            Disable the ask_user tool (the agent can still ask in its
            replies, but not through the question form)
        --no-auto-update
            Disable downloading CLI updates automatically. Copilot then
            runs the version bundled in the executable you launched
    [truncated: more than 200 lines]
strings:
  # /home/agent/.local/bin/copilot -> /home/agent/.local/lib/node_modules/@github/copilot/npm-loader.js
  # scanned 17 file(s), 245088773 byte(s) under /home/agent/.local/lib/node_modules/@github/copilot
  documented COPILOT_GITHUB_TOKEN: present
  documented GH_TOKEN: present
  documented GITHUB_TOKEN: present
  documented COPILOT_HOME: present
  #
  # variable-shaped tokens that name a credential or a location, documented or not
  ADDRCONFIG
  AI_ADDRCONFIG
  AUTHENTICATED
  AUTHENTICATING
  AUTHENTICATION
  AUTHOR
  AUTHORITY_INFO_ACCESS
  AUTHORITY_INFO_ACCESS_
  AUTHORITY_KEYID
  AUTHORITY_KEYID_
  AUTHORS
  AUTH_METHODS
  BADKEY
  BAKEYAQC
  BARE_PUBKEY
  BKEYNDSAKIB
  BKEYNHSAMIB
  BROKEN_PROFILE_FILE
  CALL_PROFILE_CUTOFF_PCT
  CLIENT_EARLY_TRAFFIC_SECRET
  CLIENT_HANDSHAKE_TRAFFIC_SECRET
  CLIENT_TRAFFIC_SECRET_0
  CLIENT_TRAFFIC_SECRET_N
  CONNECTION_TOKEN_CHARS
  COPILOT_CACHE_HOME
  COPILOT_CONNECTION_TOKEN
  COPILOT_CONNECTION_TOKEN_GENERATE
  COPILOT_GITHUB_TOKEN
  COPILOT_HOME
  COPILOT_PKG_CACHE_HOME
  CREATUREORCAMOOSEDONKEYBLUEBERRIES
  DEFAULT_SETTINGS_ENABLE_CONNECT_PROTOCOL
  DEFAULT_SETTINGS_ENABLE_PUSH
  DEFAULT_SETTINGS_HEADER_TABLE_SIZE
  DEFAULT_SETTINGS_INITIAL_WINDOW_SIZE
  DEFAULT_SETTINGS_MAX_CONCURRENT_STREAMS
  DEFAULT_SETTINGS_MAX_FRAME_SIZE
  DEFAULT_SETTINGS_MAX_HEADER_LIST_SIZE
  DH_PUBKEY
  DKEY1WJ
  DSA_PUBKEY
  DSA_PUBKEY_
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
  ERR_CPU_PROFILE_NOT_STARTED
  ERR_CPU_PROFILE_TOO_MANY
  ERR_CRYPTO_ECDH_INVALID_PUBLIC_KEY
  ERR_CRYPTO_INCOMPATIBLE_KEY
  ERR_CRYPTO_INCOMPATIBLE_KEY_OPTIONS
  ERR_CRYPTO_INVALID_AUTH_TAG
  ERR_CRYPTO_INVALID_AUTH_TAGIJR
  ERR_CRYPTO_INVALID_AUTH_TAGIJRPK
  ERR_CRYPTO_INVALID_KEYLEN
  ERR_CRYPTO_INVALID_KEYPAIR
  ERR_CRYPTO_INVALID_KEYTYPE
  ERR_CRYPTO_INVALID_KEY_OBJECT_TYPE
  ERR_CRYPTO_JWK_UNSUPPORTED_KEY_TYPE
  ERR_CRYPTO_SIGN_KEY_REQUIRED
  ERR_HEAP_PROFILE_HAVE_BEEN_STARTED
  ERR_HEAP_PROFILE_NOT_STARTED
  ERR_HTTP2_CONNECT_AUTHORITY
  ERR_HTTP2_INVALID_PACKED_SETTINGS_LENGTH
  ERR_HTTP2_MAX_PENDING_SETTINGS_ACK
  ERR_HTTP2_SETTINGS_CANCEL
  ERR_HTTP2_TOO_MANY_CUSTOM_SETTINGS
  ERR_INVALID_HTTP_TOKEN
  ERR_INVALID_PACKAGE_CONFIG
  ERR_INVALID_PACKAGE_CONFIGIJPK
  ERR_INVALID_REPL_EVAL_CONFIG
  ERR_PACKAGE_MAP_KEY_NOT_FOUND
  ERR_PROXY_INVALID_CONFIG
  ERR_UNKNOWN_CREDENTIAL
  EVP_KEYEXCH_
  EVP_KEYMGMT_
  EVP_MAX_KEY_LENGTH
  EVP_PKCS82PKEY
  EVP_PKCS82PKEY_
  EVP_PKEY
  EVP_PKEY2PKCS8
  EVP_PKEY_
  EVP_PKEY_CTX_
  EVP_PKEY_NONE
  EVP_PKEY_Q_
  EVP_SKEYMGMT_
  EVP_SKEY_
  EXAMPLE_KEY1
  EXAMPLE_KEY2
  EXTENDED_KEY_USAGE
  EXTENDED_KEY_USAGE_
  GH_TOKEN
  GITHUB_TOKEN
  HOCKEY
  HOME
  HPE_INVALID_HEADER_TOKEN
  HTTP2SETTINGS
  HTTP2SETTINGS_CALLBACK
  HTTP2_HEADER_ACCESS_CONTROL_ALLOW_CREDENTIALS
  HTTP2_HEADER_AUTHORITY
  HTTP2_HEADER_AUTHORIZATION
  HTTP2_HEADER_HTTP2_SETTINGS
  HTTP2_HEADER_PROXY_AUTHENTICATE
  HTTP2_HEADER_PROXY_AUTHORIZATION
  HTTP2_HEADER_WWW_AUTHENTICATE
  HTTP_QUOTED_STRING_TOKENS
  HTTP_STATUS_NETWORK_AUTHENTICATION_REQUIRED
  HTTP_STATUS_NON_AUTHORITATIVE_INFORMATION
  HTTP_STATUS_PROXY_AUTHENTICATION_REQUIRED
  HTTP_STATUS_UNAUTHORIZED
  HTTP_TOKEN_CODEPOINTS
  IAKAIAEKEYR
  IDENTITY_PROVIDER_AUTHENTICATION_ERROR
  IDX_OPTIONS_MAX_OUTSTANDING_SETTINGS
  IDX_OPTIONS_MAX_SETTINGS
  IDX_SETTINGS_ENABLE_CONNECT_PROTOCOL
  IDX_SETTINGS_ENABLE_PUSH
  IDX_SETTINGS_FLAGS
  IDX_SETTINGS_HEADER_TABLE_SIZE
  IDX_SETTINGS_INITIAL_WINDOW_SIZE
  IDX_SETTINGS_MAX_CONCURRENT_STREAMS
  IDX_SETTINGS_MAX_FRAME_SIZE
  IDX_SETTINGS_MAX_HEADER_LIST_SIZE
  INSPECTOR_PROFILER
  INVALID_HEADER_TOKEN
  INVALID_TOKEN
  JS_MAP_KEY_ITERATOR_TYPE
  JS_MAP_KEY_VALUE_ITERATOR_TYPE
  JS_SET_KEY_VALUE_ITERATOR_TYPE
  KAIAEKEYIQ
  KEY4
  KEYBOARD
  KEYBOARD_INTERRUPT
  KEYCAP
  KEYEXPORTREQUEST
  KEYEXPORTREQUEST_CALLBACK
  KEYGENREQUEST
  KEYGENREQUEST_CALLBACK
  KEYHOLE
  KEYPAIRGENREQUEST
  KEYPAIRGENREQUEST_CALLBACK
  KEYPRESS_DECODER
  KEYS
  KEYYN
  KEY_TAG
  KEY_UPDATE_ERROR
  LISTENER_NEW_TOKEN
  MAX_ADDITIONAL_SETTINGS
  MAX_AUTH_TAG_LENGTH
  MONKEY
  NAMING_AUTHORITY
  NAMING_AUTHORITY_
  NAUTHS
  NETSCAPE_ENCRYPTED_PKEY
  NETSCAPE_ENCRYPTED_PKEY_
  NETSCAPE_PKEY
  NETSCAPE_PKEY_
  NETWORK_AUTHENTICATION_REQUIRED
  NEW_TOKEN
  NGHTTP2_SETTINGS_ENABLE_CONNECT_PROTOCOL
  NGHTTP2_SETTINGS_ENABLE_PUSH
  NGHTTP2_SETTINGS_HEADER_TABLE_SIZE
  NGHTTP2_SETTINGS_INITIAL_WINDOW_SIZE
  NGHTTP2_SETTINGS_MAX_CONCURRENT_STREAMS
  NGHTTP2_SETTINGS_MAX_FRAME_SIZE
  NGHTTP2_SETTINGS_MAX_HEADER_LIST_SIZE
  NGHTTP2_SETTINGS_TIMEOUT
  NODE_TLS_REJECT_UNAUTHORIZED
  NON_AUTHORITATIVE_INFORMATION
  NOTAUTH
  NOT_HTTP_TOKEN_CODE_POINT
  NO_AUTH
  ONLY_CONFIGURABLE
  ON_HEAP_BASIC_BLOCK_PROFILER_DATA_TYPE
  OSC7577_TOKEN
  OSSL_AUTHORITY_ATTRIBUTE_ID_SYNTAX
  OSSL_AUTHORITY_ATTRIBUTE_ID_SYNTAX_
  OSSL_CMP_CAKEYUPDANNCONTENT
  OSSL_CMP_CAKEYUPDANNCONTENT_
  OSSL_CMP_CERTIFIEDKEYPAIR
  OSSL_CMP_CERTIFIEDKEYPAIR_
    [truncated: more than 200 lines]
baseline-env-COPILOT_HOME:
  # /home/agent/probe-target
  d /home/agent/probe-target
  # /home/agent/.copilot
  (absent)
delta-env-COPILOT_HOME:
  (no change: nothing was created, moved or removed at the watched locations)
container-delta:
  C /etc
  C /home/agent
  C /home
  A /home/agent/.cache
  A /home/agent/.cache/copilot
  A /home/agent/.cache/copilot/pkg
  A /home/agent/.cache/copilot/pkg/linux-x64
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/.extraction-complete
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/LICENSE.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/animations
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/animations/banner.json.gz
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/app.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/assets
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/assets/copilot.ico
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/assets/copilot.png
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/assets/copilot.svg
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/assets/copilot_win.png
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/customize-cloud-agent
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/customize-cloud-agent/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/discover-resources
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/discover-resources/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/github-pr-media
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/github-pr-media/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/pr-stack
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin/pr-stack/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/customize-cloud-agent
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/customize-cloud-agent/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/discover-resources
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/discover-resources/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/github-pr-media
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/github-pr-media/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/pr-stack
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/builtin-skills/pr-stack/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/changelog.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/cli-main.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/canvas.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/cliVersion.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/client.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/copilotRequestHandler.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/docs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/docs/agent-author.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/docs/examples.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/docs/extensions.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/docs/workflows.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/entra.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/extension.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/extension.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/ffiRuntimeHost.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/generated
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/generated/lifecycle-diagnostics.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/generated/options-compatibility.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/generated/rpc.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/generated/session-events.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/host.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/index.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/index.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/installationConfirmation.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/jsonValue.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/jsonrpcTypes.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/localModelJson.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/optionsCompatibility.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/providerConfiguration.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/rpcCancellation.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/runtimeArtifacts.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/schema.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/sdkProtocolVersion.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/session.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/sessionFsProvider.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/settingsJson.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/taskAnalyticsJson.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/telemetry.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/toolSet.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/types.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/copilot-sdk/workflow.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/code-review.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/explore.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/rem-agent.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/research.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/rubber-duck.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/security-review.agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/cloud-session-search.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/github-context-memory.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/github-context.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/session-search.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/subconscious-agent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/test-sidekick-context-changed.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/test-sidekick-persistent.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/test-sidekick-restart.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/definitions/sidekick/test-sidekick-trigger-once.yaml
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/index.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/npm-loader.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/package.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/.release-target
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks/chunk-HT3H7ECD.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks/chunk-O3N3VFL2.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks/chunk-SN5CGYQQ.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks/run-2PFX6BY5.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/chunks/sessionHost-3MGTA5DN.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/extension.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/extension.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/agent.system-darwin.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/agent.system.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/agent.user.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_matcher.system.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_matcher.user.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_refiner.system.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_refiner.user.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_seeder.system.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/prompts/idea_seeder.user.md.j2
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/workflow-agents
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/extensions/autoimprove/workflow-agents/autoimprove-source-data-only.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/autoimprove/plugin.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/.mcp.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/.plugin
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/.plugin/plugin.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/.release-target
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/README.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/channel.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/dist
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/dist/browser-mcp.cjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/dist/browser-run-worker.cjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/dist/native-host.cjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/hooks
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/hooks/hooks.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/activate.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/browserPrerequisites.d.mts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/browserSessionHook.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/deactivate.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/doctor.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/scripts/nativeMessagingRegistration.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/activate
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/activate/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/browser-use
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/browser-use/BROWSER-RUN.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/browser-use/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/deactivate
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/deactivate/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/doctor
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/browser-use/skills/doctor/SKILL.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use/.release-target
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use/computer-use-mcp
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use/copilot-computer-use
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use/mcp.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/plugins/computer-use/plugin.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/Unicode.LICENSE.txt
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/cli-native.node
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-launcher
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-runtime
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/foundry-local-runtime.LICENSE.txt
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/foundry-local-runtime.ThirdPartyNotices.txt
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/foundry-local-sdk.LICENSE
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/libfoundry_local.so
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/libpv_recorder.so
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.6af4a7fb9ec840fabc249e68caf216f5/pv_recorder.LICENSE
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/copilot-voice-assets.path
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/prebuilds/linux-x64/runtime.node
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/preloads
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/preloads/extension_bootstrap.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/preloads/extension_sdk_resolver.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/bash-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/c-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/cpp-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/csharp-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/css-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/go-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/html-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/java-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/javascript-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/json-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/php-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/python-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/ruby-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/rust-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/scala-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/queries/typescript-highlights.scm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/restart-supervisor.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/ripgrep
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/ripgrep/bin
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/ripgrep/bin/linux-x64
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/ripgrep/bin/linux-x64/rg
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/schemas
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/schemas/api.schema.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/schemas/extension-manifest.schema.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/schemas/lifecycle-diagnostics.schema.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/schemas/session-events.schema.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/sea-loader.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tgrep
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tgrep/bin
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tgrep/bin/linux-x64
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tgrep/bin/linux-x64/tgrep
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-bash.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-c.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-c_sharp.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-cpp.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-css.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-go.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-html.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-java.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-javascript.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-json.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-php.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-python.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-ruby.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-rust.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-scala.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-tsx.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter-typescript.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/tree-sitter.wasm
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/index.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/LICENSE
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/README.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/cli
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/cli/build.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/cli/index.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/cli/utils.mjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/CNAME
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/README.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/application.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/browser-window.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/menu.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/notification.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/tray.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/types.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/web-context.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/api/webview.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/getting-started
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/getting-started/event-loop.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/getting-started/installation.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/getting-started/quick-start.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/building-executables.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/cookies-and-storage.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/custom-protocols.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/frameless-windows.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/ipc-messaging.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/menus.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/guides/multiple-windows.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform/android.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform/ios.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform/linux.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform/macos.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/docs/platform/windows.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/index.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/index.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/js-bindings.d.ts
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/js-bindings.js
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/node_modules
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/node_modules/.bin
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/node_modules/.bin/webview
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/node_modules/.bin/webviewjs
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview/package.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview-linux-x64-gnu
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview-linux-x64-gnu/README.md
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview-linux-x64-gnu/package.json
  A /home/agent/.cache/copilot/pkg/linux-x64/1.0.122/webview/node_modules/@webviewjs/webview-linux-x64-gnu/webview.linux-x64-gnu.node
  A /home/agent/.local
  A /home/agent/.local/bin
  A /home/agent/.local/bin/copilot
  A /home/agent/.local/lib
  A /home/agent/.local/lib/node_modules
  A /home/agent/.local/lib/node_modules/@github
  A /home/agent/.local/lib/node_modules/@github/copilot
  A /home/agent/.local/lib/node_modules/@github/copilot/LICENSE.md
  A /home/agent/.local/lib/node_modules/@github/copilot/README.md
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/.bin
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/.bin/copilot-linux-x64
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/@github
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/@github/copilot-linux-x64
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/@github/copilot-linux-x64/LICENSE.md
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/@github/copilot-linux-x64/README.md
  A /home/agent/.local/lib/node_modules/@github/copilot/node_modules/@github/copilot-linux-x64/Unicode.LICENSE.txt
    [truncated: more than 300 lines]
