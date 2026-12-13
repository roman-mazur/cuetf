package res

import "list"

azurerm_windows_web_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_windows_web_app")
	close({
		auth_settings?:     matchN(1, [#auth_settings, list.MaxItems(1) & [...#auth_settings]])
		auth_settings_v2?:  matchN(1, [#auth_settings_v2, list.MaxItems(1) & [...#auth_settings_v2]])
		backup?:            matchN(1, [#backup, list.MaxItems(1) & [...#backup]])
		connection_string?: matchN(1, [#connection_string, [...#connection_string]])
		identity?:          matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		logs?:              matchN(1, [#logs, list.MaxItems(1) & [...#logs]])
		site_config!:       matchN(1, [#site_config, list.MaxItems(1) & list.MinItems(1) & [...#site_config]])
		sticky_settings?:   matchN(1, [#sticky_settings, list.MaxItems(1) & [...#sticky_settings]])
		storage_account?:   matchN(1, [#storage_account, [...#storage_account]])
		timeouts?:          #timeouts

		// A map of key-value pairs of App Settings.
		app_settings?: [string]: string

		// Whether Client Affinity should be enabled.
		client_affinity_enabled?: bool

		// Whether Client Certificates should be enabled.
		client_certificate_enabled?: bool

		// Paths to exclude when using client certificates, separated by `;`.
		client_certificate_exclusion_paths?: string

		// The Client Certificate mode. This property has no effect when
		// `client_certificate_enabled` is `false`.
		client_certificate_mode?: string

		// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
		custom_domain_verification_id?: string
		default_hostname?:              string

		// Whether the Windows Web App should be enabled.
		enabled?: bool

		// Whether to enable end-to-end TLS encryption.
		end_to_end_tls_encryption_enabled?: bool

		// Whether the default FTP Basic Authentication publishing profile should be enabled.
		ftp_publish_basic_authentication_enabled?: bool

		// The ID of the App Service Environment used by App Service.
		hosting_environment_id?: string

		// Whether the Windows Web App should require HTTPS connections.
		https_only?: bool

		// The User Assigned Identity ID used for accessing KeyVault secrets. The
		// identity must be assigned to the application in the `identity` block. [For
		// more information see - Access vaults with a user-assigned
		// identity](https://learn.microsoft.com/azure/app-service/app-service-key-vault-references#access-vaults-with-a-user-assigned-identity).
		key_vault_reference_identity_id?: string
		id?:                              string

		// The Kind value for this Windows Web App.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Windows Web App.
		name!: string

		// A list of outbound IP addresses - such as `["52.23.25.3", "52.143.43.12"]`.
		outbound_ip_address_list?: [...string]

		// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`.
		outbound_ip_addresses?: string

		// A list of possible outbound IP address.
		possible_outbound_ip_address_list?: [...string]

		// A comma separated list of outbound IP addresses - such as
		// `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in
		// use. Superset of `outbound_ip_addresses`.
		possible_outbound_ip_addresses?: string

		// Whether public network access should be enabled for the Web App.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Service Plan that this Windows App Service will be created in.
		service_plan_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether backup and restore operations over the linked Virtual Network are enabled.
		virtual_network_backup_restore_enabled?: bool
		site_credential?: [...close({
			name?:     string
			password?: string
		})]

		// Whether traffic for the image pull should be routed over the Virtual Network.
		virtual_network_image_pull_enabled?: bool

		// The subnet ID which will be used by this Web App for [regional Virtual
		// Network
		// integration](https://learn.microsoft.com/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
		virtual_network_subnet_id?: string

		// Whether the default WebDeploy Basic Authentication publishing credentials are enabled.
		webdeploy_publish_basic_authentication_enabled?: bool

		// The local path and filename of the Zip packaged application to deploy to this Windows Web App.
		zip_deploy_file?: string
	})

	#auth_settings: close({
		active_directory?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/active_directory",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/active_directory"],
		])
		facebook?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/facebook",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/facebook"],
		])
		github?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/github",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/github"],
		])
		google?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/google",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/google"],
		])
		microsoft?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/microsoft",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/microsoft"],
		])
		twitter?: matchN(1, [
			_#defs."/$defs/auth_settings/$defs/twitter",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings/$defs/twitter"],
		])

		// A map of Login Parameters to send to the OpenID Connect authorization
		// endpoint when a user logs in.
		additional_login_parameters?: [string]: string

		// A list of External URLs that can be redirected to as part of logging in or
		// logging out of the Windows Web App.
		allowed_external_redirect_urls?: [...string]

		// The default authentication provider to use when multiple providers are configured.
		default_provider?: string

		// Whether the Authentication / Authorization feature should be enabled.
		enabled!: bool

		// The OpenID Connect Issuer URI that represents the entity which issues access tokens.
		issuer?: string

		// The RuntimeVersion of the Authentication / Authorization feature in use.
		runtime_version?: string

		// The number of hours after session token expiration that a session token can
		// be used to call the token refresh API.
		token_refresh_extension_hours?: number

		// Whether the Windows Web App should durably store platform-specific security
		// tokens that are obtained during login flows.
		token_store_enabled?: bool

		// The action to take when an unauthenticated client attempts to access the app.
		unauthenticated_client_action?: string
	})

	#auth_settings_v2: close({
		active_directory_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/active_directory_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/active_directory_v2"],
		])
		apple_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/apple_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/apple_v2"],
		])
		azure_static_web_app_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/azure_static_web_app_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/azure_static_web_app_v2"],
		])
		custom_oidc_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/custom_oidc_v2",
			[..._#defs."/$defs/auth_settings_v2/$defs/custom_oidc_v2"],
		])
		facebook_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/facebook_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/facebook_v2"],
		])
		github_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/github_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/github_v2"],
		])
		google_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/google_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/google_v2"],
		])
		login!: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/login",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/login"],
		])
		microsoft_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/microsoft_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/microsoft_v2"],
		])
		twitter_v2?: matchN(1, [
			_#defs."/$defs/auth_settings_v2/$defs/twitter_v2",
			list.MaxItems(1) & [..._#defs."/$defs/auth_settings_v2/$defs/twitter_v2"],
		])

		// Whether the AuthV2 Settings should be enabled.
		auth_enabled?: bool

		// The path to the App Auth settings. **Note:** Relative Paths are evaluated
		// from the Site Root directory.
		config_file_path?: string

		// The Default Authentication Provider to use when the `unauthenticated_action`
		// is set to `RedirectToLoginPage`. Possible values include: `apple`,
		// `azureactivedirectory`, `facebook`, `github`, `google`, `twitter` and the
		// `name` of your `custom_oidc_v2` provider.
		default_provider?: string

		// The paths which should be excluded from the `unauthenticated_action` when it
		// is set to `RedirectToLoginPage`.
		excluded_paths?: [...string]

		// The convention used to determine the URL of the request made.
		forward_proxy_convention?: string

		// The name of the header containing the host of the request.
		forward_proxy_custom_host_header_name?: string

		// The name of the header containing the scheme of the request.
		forward_proxy_custom_scheme_header_name?: string

		// The prefix that should precede all the authentication and authorisation paths.
		http_route_api_prefix?: string

		// Whether the authentication flow should be used for all requests.
		require_authentication?: bool

		// Whether HTTPS should be required on connections.
		require_https?: bool

		// The Runtime Version of the Authentication and Authorisation feature of this App.
		runtime_version?: string

		// The action to take for requests made without authentication.
		unauthenticated_action?: string
	})

	#backup: close({
		schedule!: matchN(1, [
			_#defs."/$defs/backup/$defs/schedule",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/backup/$defs/schedule"],
		])

		// Whether this backup job should be enabled.
		enabled?: bool

		// The name which should be used for this Backup.
		name!: string

		// The SAS URL to the container.
		storage_account_url!: string
	})

	#connection_string: close({
		// The name which should be used for this Connection.
		name!: string

		// Type of database.
		type!: string

		// The connection string value.
		value!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#logs: close({
		application_logs?: matchN(1, [
			_#defs."/$defs/logs/$defs/application_logs",
			list.MaxItems(1) & [..._#defs."/$defs/logs/$defs/application_logs"],
		])
		http_logs?: matchN(1, [
			_#defs."/$defs/logs/$defs/http_logs",
			list.MaxItems(1) & [..._#defs."/$defs/logs/$defs/http_logs"],
		])
		detailed_error_messages?: bool
		failed_request_tracing?:  bool
	})

	#site_config: close({
		application_stack?: matchN(1, [
			_#defs."/$defs/site_config/$defs/application_stack",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/application_stack"],
		])
		auto_heal_setting?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting"],
		])
		cors?: matchN(1, [
			_#defs."/$defs/site_config/$defs/cors",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/cors"],
		])
		handler_mapping?: matchN(1, [
			_#defs."/$defs/site_config/$defs/handler_mapping",
			[..._#defs."/$defs/site_config/$defs/handler_mapping"],
		])
		ip_restriction?: matchN(1, [
			_#defs."/$defs/site_config/$defs/ip_restriction",
			[..._#defs."/$defs/site_config/$defs/ip_restriction"],
		])
		scm_ip_restriction?: matchN(1, [
			_#defs."/$defs/site_config/$defs/scm_ip_restriction",
			[..._#defs."/$defs/site_config/$defs/scm_ip_restriction"],
		])
		virtual_application?: matchN(1, [
			_#defs."/$defs/site_config/$defs/virtual_application",
			[..._#defs."/$defs/site_config/$defs/virtual_application"],
		])

		// If this Windows Web App is Always On enabled.
		always_on?: bool

		// The URL to the API Definition for this Windows Web App.
		api_definition_url?: string

		// The API Management API ID this Windows Web App Slot is associated with.
		api_management_api_id?: string

		// The App command line to launch.
		app_command_line?: string

		// The Client ID of the Managed Service Identity to use for connections to the
		// Azure Container Registry.
		container_registry_managed_identity_client_id?: string

		// Whether connections for Azure Container Registry should use Managed Identity.
		container_registry_use_managed_identity?: bool

		// A list of Default Documents for the Windows Web App.
		default_documents?:              [...string]
		detailed_error_logging_enabled?: bool

		// The State of FTP / FTPS service.
		ftps_state?: string

		// The amount of time in minutes that a node can be unhealthy before being
		// removed from the load balancer.
		health_check_eviction_time_in_min?: number

		// The path to the Health Check.
		health_check_path?: string

		// Whether the HTTP2 should be enabled.
		http2_enabled?: bool

		// The Site load balancing.
		load_balancing_mode?:           string
		ip_restriction_default_action?: string

		// Use Local MySQL.
		local_mysql_enabled?: bool
		linux_fx_version?:    string

		// Managed pipeline mode.
		managed_pipeline_mode?: string

		// The configures the minimum cipher suite of TLS required for SSL requests.
		minimum_tls_cipher_suite?: string

		// The configures the minimum version of TLS required for SSL requests.
		minimum_tls_version?: string

		// Whether Remote Debugging should be enabled.
		remote_debugging_enabled?: bool

		// The Remote Debugging Version.
		remote_debugging_version?: string

		// The configures the minimum version of TLS required for SSL requests to the SCM site.
		scm_minimum_tls_version?: string

		// Whether the Windows Web App `ip_restriction` configuration should be used for the SCM also.
		scm_use_main_ip_restriction?: bool

		// Whether the Windows Web App should use a 32-bit worker.
		use_32_bit_worker?:                 bool
		scm_ip_restriction_default_action?: string

		// Whether all outbound traffic should have Virtual Network Security Groups and
		// User Defined Routes applied.
		vnet_route_all_enabled?: bool

		// Whether Web Sockets should be enabled.
		websockets_enabled?: bool
		scm_type?:           string

		// The number of Workers for this Windows App Service.
		worker_count?:       number
		windows_fx_version?: string
	})

	#sticky_settings: close({
		app_setting_names?:       [...string]
		connection_string_names?: [...string]
	})

	#storage_account: close({
		access_key!:   string
		account_name!: string
		mount_path?:   string
		name!:         string
		share_name!:   string
		type!:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/auth_settings/$defs/active_directory": close({
		// A list of Allowed audience values to consider when validating JWTs issued by
		// Azure Active Directory.
		allowed_audiences?: [...string]

		// The ID of the Client to use to authenticate with Azure Active Directory.
		client_id!: string

		// The Client Secret for the Client ID.
		client_secret?: string

		// The App Setting name that contains the client secret of the Client.
		client_secret_setting_name?: string
	})

	_#defs: "/$defs/auth_settings/$defs/facebook": close({
		// The App ID of the Facebook app used for login.
		app_id!: string

		// The App Secret of the Facebook app used for Facebook Login.
		app_secret?: string

		// The app setting name that contains the `app_secret` value used for Facebook Login.
		app_secret_setting_name?: string

		// A list of OAuth 2.0 scopes to be requested as part of Facebook Login authentication.
		oauth_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings/$defs/github": close({
		// The ID of the GitHub app used for login.
		client_id!: string

		// The Client Secret of the GitHub app used for GitHub Login.
		client_secret?: string

		// The app setting name that contains the `client_secret` value used for GitHub Login.
		client_secret_setting_name?: string

		// A list of OAuth 2.0 scopes that will be requested as part of GitHub Login authentication.
		oauth_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings/$defs/google": close({
		// The OpenID Connect Client ID for the Google web application.
		client_id!: string

		// The client secret associated with the Google web application.
		client_secret?: string

		// The app setting name that contains the `client_secret` value used for Google Login.
		client_secret_setting_name?: string

		// A list of OAuth 2.0 scopes that will be requested as part of Google Sign-In
		// authentication. If not specified, `openid`, `profile`, and `email` are used
		// as default scopes.
		oauth_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings/$defs/microsoft": close({
		// The OAuth 2.0 client ID that was created for the app used for authentication.
		client_id!: string

		// The OAuth 2.0 client secret that was created for the app used for authentication.
		client_secret?: string

		// The app setting name containing the OAuth 2.0 client secret that was created
		// for the app used for authentication.
		client_secret_setting_name?: string

		// The list of OAuth 2.0 scopes that will be requested as part of Microsoft
		// Account authentication. If not specified, `wl.basic` is used as the default
		// scope.
		oauth_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings/$defs/twitter": close({
		// The OAuth 1.0a consumer key of the Twitter application used for sign-in.
		consumer_key!: string

		// The OAuth 1.0a consumer secret of the Twitter application used for sign-in.
		consumer_secret?: string

		// The app setting name that contains the OAuth 1.0a consumer secret of the
		// Twitter application used for sign-in. Cannot be specified with
		// `consumer_secret`.
		consumer_secret_setting_name?: string
	})

	_#defs: "/$defs/auth_settings_v2/$defs/active_directory_v2": close({
		// The list of allowed Applications for the Default Authorisation Policy.
		allowed_applications?: [...string]

		// A list of Allowed audience values to consider when validating JWTs issued by
		// Azure Active Directory.
		allowed_audiences?: [...string]

		// The list of allowed Group Names for the Default Authorisation Policy.
		allowed_groups?: [...string]

		// The list of allowed Identities for the Default Authorisation Policy.
		allowed_identities?: [...string]

		// The ID of the Client to use to authenticate with Azure Active Directory.
		client_id!: string

		// The thumbprint of the certificate used for signing purposes.
		client_secret_certificate_thumbprint?: string

		// The App Setting name that contains the client secret of the Client.
		client_secret_setting_name?: string

		// A list of Allowed Client Applications in the JWT Claim.
		jwt_allowed_client_applications?: [...string]

		// A list of Allowed Groups in the JWT Claim.
		jwt_allowed_groups?: [...string]

		// A map of key-value pairs to send to the Authorisation Endpoint when a user logs in.
		login_parameters?: [string]: string

		// The Azure Tenant Endpoint for the Authenticating Tenant. e.g.
		// `https://login.microsoftonline.com/v2.0/{tenant-guid}/`.
		tenant_auth_endpoint!: string

		// Whether the www-authenticate provider should be omitted from the request.
		www_authentication_disabled?: bool
	})

	_#defs: "/$defs/auth_settings_v2/$defs/apple_v2": close({
		// The OpenID Connect Client ID for the Apple web application.
		client_id!: string

		// The app setting name that contains the `client_secret` value used for Apple Login.
		client_secret_setting_name!: string
		login_scopes?:               [...string]
	})

	_#defs: "/$defs/auth_settings_v2/$defs/azure_static_web_app_v2": close({
		// The ID of the Client to use to authenticate with Azure Static Web App Authentication.
		client_id!: string
	})

	_#defs: "/$defs/auth_settings_v2/$defs/custom_oidc_v2": close({
		// The endpoint to make the Authorisation Request.
		authorisation_endpoint?: string

		// The endpoint that provides the keys necessary to validate the token.
		certification_uri?: string

		// The Client Credential Method used.
		client_credential_method?: string

		// The ID of the Client to use to authenticate with this Custom OIDC.
		client_id!: string

		// The App Setting name that contains the secret for this Custom OIDC Client.
		client_secret_setting_name?: string

		// The endpoint that issued the Token.
		issuer_endpoint?: string

		// The name of the Custom OIDC Authentication Provider.
		name!: string

		// The name of the claim that contains the users name.
		name_claim_type?: string

		// The endpoint that contains all the configuration endpoints for this Custom OIDC provider.
		openid_configuration_endpoint!: string

		// The list of the scopes that should be requested while authenticating.
		scopes?: [...string]

		// The endpoint used to request a Token.
		token_endpoint?: string
	})

	_#defs: "/$defs/auth_settings_v2/$defs/facebook_v2": close({
		// The App ID of the Facebook app used for login.
		app_id!: string

		// The app setting name that contains the `app_secret` value used for Facebook Login.
		app_secret_setting_name!: string

		// The version of the Facebook API to be used while logging in.
		graph_api_version?: string

		// A list of scopes to be requested as part of Facebook Login authentication.
		login_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings_v2/$defs/github_v2": close({
		// The ID of the GitHub app used for login.
		client_id!: string

		// The app setting name that contains the `client_secret` value used for GitHub Login.
		client_secret_setting_name!: string

		// A list of OAuth 2.0 scopes that will be requested as part of GitHub Login authentication.
		login_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings_v2/$defs/google_v2": close({
		// A list of Allowed Audiences that will be requested as part of Google Sign-In authentication.
		allowed_audiences?: [...string]

		// The OpenID Connect Client ID for the Google web application.
		client_id!: string

		// The app setting name that contains the `client_secret` value used for Google Login.
		client_secret_setting_name!: string

		// A list of Login scopes that will be requested as part of Google Sign-In authentication.
		login_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings_v2/$defs/login": close({
		// External URLs that can be redirected to as part of logging in or logging out
		// of the app. This is an advanced setting typically only needed by Windows
		// Store application backends. **Note:** URLs within the current domain are
		// always implicitly allowed.
		allowed_external_redirect_urls?: [...string]

		// The method by which cookies expire.
		cookie_expiration_convention?: string

		// The time after the request is made when the session cookie should expire.
		cookie_expiration_time?: string

		// The endpoint to which logout requests should be made.
		logout_endpoint?: string

		// The time after the request is made when the nonce should expire.
		nonce_expiration_time?: string

		// Whether the fragments from the request should be preserved after the login request is made.
		preserve_url_fragments_for_logins?: bool

		// The number of hours after session token expiration that a session token can
		// be used to call the token refresh API.
		token_refresh_extension_time?: number

		// Whether the Token Store configuration should be enabled.
		token_store_enabled?: bool

		// The directory path in the App Filesystem in which the tokens will be stored.
		token_store_path?: string

		// The name of the app setting which contains the SAS URL of the blob storage containing the tokens.
		token_store_sas_setting_name?: string

		// Whether the nonce should be validated while completing the login flow.
		validate_nonce?: bool
	})

	_#defs: "/$defs/auth_settings_v2/$defs/microsoft_v2": close({
		// A list of Allowed Audiences that will be requested as part of Microsoft Sign-In authentication.
		allowed_audiences?: [...string]

		// The OAuth 2.0 client ID that was created for the app used for authentication.
		client_id!: string

		// The app setting name containing the OAuth 2.0 client secret that was created
		// for the app used for authentication.
		client_secret_setting_name!: string

		// The list of Login scopes that will be requested as part of Microsoft Account authentication.
		login_scopes?: [...string]
	})

	_#defs: "/$defs/auth_settings_v2/$defs/twitter_v2": close({
		// The OAuth 1.0a consumer key of the Twitter application used for sign-in.
		consumer_key!: string

		// The app setting name that contains the OAuth 1.0a consumer secret of the
		// Twitter application used for sign-in.
		consumer_secret_setting_name!: string
	})

	_#defs: "/$defs/backup/$defs/schedule": close({
		// How often the backup should be executed (e.g. for weekly backup, this should
		// be set to `7` and `frequency_unit` should be set to `Day`).
		frequency_interval!: number

		// The unit of time for how often the backup should take place.
		frequency_unit!: string

		// Whether the service should keep at least one backup, regardless of age of backup.
		keep_at_least_one_backup?: bool

		// The time the backup was last attempted.
		last_execution_time?: string

		// After how many days backups should be deleted.
		retention_period_days?: number

		// When the schedule should start working in RFC-3339 format.
		start_time?: string
	})

	_#defs: "/$defs/logs/$defs/application_logs": close({
		azure_blob_storage?: matchN(1, [
			_#defs."/$defs/logs/$defs/application_logs/$defs/azure_blob_storage",
			list.MaxItems(1) & [..._#defs."/$defs/logs/$defs/application_logs/$defs/azure_blob_storage"],
		])
		file_system_level!: string
	})

	_#defs: "/$defs/logs/$defs/application_logs/$defs/azure_blob_storage": close({
		level!:             string
		retention_in_days!: number
		sas_url!:           string
	})

	_#defs: "/$defs/logs/$defs/http_logs": close({
		azure_blob_storage?: matchN(1, [
			_#defs."/$defs/logs/$defs/http_logs/$defs/azure_blob_storage",
			list.MaxItems(1) & [..._#defs."/$defs/logs/$defs/http_logs/$defs/azure_blob_storage"],
		])
		file_system?: matchN(1, [
			_#defs."/$defs/logs/$defs/http_logs/$defs/file_system",
			list.MaxItems(1) & [..._#defs."/$defs/logs/$defs/http_logs/$defs/file_system"],
		])
	})

	_#defs: "/$defs/logs/$defs/http_logs/$defs/azure_blob_storage": close({
		retention_in_days?: number
		sas_url!:           string
	})

	_#defs: "/$defs/logs/$defs/http_logs/$defs/file_system": close({
		retention_in_days!: number
		retention_in_mb!:   number
	})

	_#defs: "/$defs/site_config/$defs/application_stack": close({
		current_stack?:            string
		docker_image_name?:        string
		docker_registry_password?: string
		docker_registry_url?:      string
		docker_registry_username?: string

		// The version of DotNetCore to use.
		dotnet_core_version?: string
		dotnet_version?:      string

		// Whether the application should use the embedded web server for the version of Java in use.
		java_embedded_server_enabled?: bool
		java_version?:                 string
		node_version?:                 string
		php_version?:                  string
		python?:                       bool
		tomcat_version?:               string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting": close({
		action!: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/action",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/action"],
		])
		trigger!: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger"],
		])
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/action": close({
		custom_action?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/action/$defs/custom_action",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/action/$defs/custom_action"],
		])
		action_type!:                    string
		minimum_process_execution_time?: string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/action/$defs/custom_action": close({
		executable!: string
		parameters?: string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/trigger": close({
		requests?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/requests",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/requests"],
		])
		slow_request?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request"],
		])
		slow_request_with_path?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request_with_path",
			[..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request_with_path"],
		])
		status_code?: matchN(1, [
			_#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/status_code",
			[..._#defs."/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/status_code"],
		])
		private_memory_kb?: number
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/requests": close({
		count!:    number
		interval!: string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request": close({
		count!:      number
		interval!:   string
		time_taken!: string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/slow_request_with_path": close({
		count!:      number
		interval!:   string
		path?:       string
		time_taken!: string
	})

	_#defs: "/$defs/site_config/$defs/auto_heal_setting/$defs/trigger/$defs/status_code": close({
		count!:             number
		interval!:          string
		path?:              string
		status_code_range!: string
		sub_status?:        number
		win32_status_code?: number
	})

	_#defs: "/$defs/site_config/$defs/cors": close({
		// A list of origins that should be allowed to make cross-origin calls.
		allowed_origins?: [...string]

		// Whether credentials are allowed in CORS requests.
		support_credentials?: bool
	})

	_#defs: "/$defs/site_config/$defs/handler_mapping": close({
		arguments?:             string
		extension!:             string
		script_processor_path!: string
	})

	_#defs: "/$defs/site_config/$defs/ip_restriction": close({
		// The action to take.
		action?: string

		// The description of the IP restriction rule.
		description?: string
		headers?: [...close({
			x_azure_fdid?:      [...string]
			x_fd_health_probe?: [...string]
			x_forwarded_for?:   [...string]
			x_forwarded_host?:  [...string]
		})]

		// The CIDR notation of the IP or IP Range to match. For example: `10.0.0.0/24`
		// or `192.168.10.1/32` or `fe80::/64` or `13.107.6.152/31,13.107.128.0/22`.
		ip_address?: string

		// The name which should be used for this `ip_restriction`.
		name?: string

		// The priority value of this `ip_restriction`.
		priority?: number

		// The Service Tag used for this IP Restriction.
		service_tag?: string

		// The Virtual Network Subnet ID used for this IP Restriction.
		virtual_network_subnet_id?: string
	})

	_#defs: "/$defs/site_config/$defs/scm_ip_restriction": close({
		// The action to take.
		action?: string

		// The description of the IP restriction rule.
		description?: string
		headers?: [...close({
			x_azure_fdid?:      [...string]
			x_fd_health_probe?: [...string]
			x_forwarded_for?:   [...string]
			x_forwarded_host?:  [...string]
		})]

		// The CIDR notation of the IP or IP Range to match. For example: `10.0.0.0/24`
		// or `192.168.10.1/32` or `fe80::/64` or `13.107.6.152/31,13.107.128.0/22`.
		ip_address?: string

		// The name which should be used for this `ip_restriction`.
		name?: string

		// The priority value of this `ip_restriction`.
		priority?: number

		// The Service Tag used for this IP Restriction.
		service_tag?: string

		// The Virtual Network Subnet ID used for this IP Restriction.
		virtual_network_subnet_id?: string
	})

	_#defs: "/$defs/site_config/$defs/virtual_application": close({
		virtual_directory?: matchN(1, [
			_#defs."/$defs/site_config/$defs/virtual_application/$defs/virtual_directory",
			[..._#defs."/$defs/site_config/$defs/virtual_application/$defs/virtual_directory"],
		])
		physical_path!: string
		preload!:       bool
		virtual_path!:  string
	})

	_#defs: "/$defs/site_config/$defs/virtual_application/$defs/virtual_directory": close({
		physical_path?: string
		virtual_path?:  string
	})
}
