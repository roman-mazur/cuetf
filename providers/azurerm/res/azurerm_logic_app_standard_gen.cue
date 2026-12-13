package res

import "list"

azurerm_logic_app_standard: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_standard")
	close({
		connection_string?: matchN(1, [#connection_string, [...#connection_string]])
		identity?:          matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		site_config?:       matchN(1, [#site_config, list.MaxItems(1) & [...#site_config]])
		timeouts?:          #timeouts

		// The ID of the App Service Plan within which to create this Logic App.
		app_service_plan_id!: string

		// A map of key-value pairs for [App
		// Settings](https://learn.microsoft.com/azure/azure-functions/functions-app-settings)
		// and custom values.
		app_settings?: [string]: string

		// If `use_extension_bundle` is set to `true` this controls the allowed range for bundle versions.
		bundle_version?: string

		// Whether the Logic App should send session affinity cookies, which route
		// client requests in the same session to the same instance.
		client_affinity_enabled?: bool

		// The mode of the Logic App's client certificates requirement for incoming requests.
		client_certificate_mode?: string

		// An identifier used by App Service to perform domain ownership verification via DNS TXT record.
		custom_domain_verification_id?: string
		default_hostname?:              string

		// Whether the Logic App is enabled.
		enabled?: bool

		// Whether the FTP basic authentication publishing profile is enabled.
		ftp_publish_basic_authentication_enabled?: bool

		// Whether the Logic App can only be accessed via HTTPS.
		https_only?: bool

		// The User Assigned Identity ID used for accessing KeyVault secrets.
		key_vault_reference_identity_id?: string
		id?:                              string

		// The Logic App kind.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Logic App.
		name!: string

		// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`.
		outbound_ip_addresses?: string

		// A comma separated list of outbound IP addresses - such as
		// `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in
		// use. Superset of `outbound_ip_addresses`.
		possible_outbound_ip_addresses?: string

		// Whether Public Network Access should be enabled.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the default SCM basic authentication publishing profile is enabled.
		scm_publish_basic_authentication_enabled?: bool

		// The access key which will be used to access the backend Storage Account for the Logic App.
		storage_account_access_key?: string

		// The backend Storage Account name which will be used by this Logic App (e.g.
		// for Stateful workflows data).
		storage_account_name?: string
		site_credential?: [...close({
			password?: string
			username?: string
		})]

		// The name of the share used by the Logic App, if you want to use a custom
		// name. This corresponds to the WEBSITE_CONTENTSHARE appsetting, which this
		// resource will create for you. If you don't specify a name, then this
		// resource will generate a dynamic name. This setting is useful if you want to
		// provision a Storage Account and create a share using
		// `azurerm_storage_share`.
		storage_account_share_name?: string

		// The Key Vault Secret ID, optionally including version, that contains the
		// connection string to the backend Storage Account for the Logic App.
		storage_key_vault_secret_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether the Logic App should use the bundled extension package. If true, then
		// application settings for `AzureFunctionsJobHost__extensionBundle__id` and
		// `AzureFunctionsJobHost__extensionBundle__version` will be created.
		use_extension_bundle?: bool

		// The runtime version associated with the Logic App.
		version?: string

		// The subnet ID which will be used by this resource for [regional Virtual
		// Network
		// integration](https://learn.microsoft.com/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
		virtual_network_subnet_id?: string

		// Whether allow routing traffic between the Logic App and Storage Account
		// content share through a Virtual Network.
		vnet_content_share_enabled?: bool
	})

	#connection_string: close({
		// The name of the Connection String.
		name!: string

		// The type of the Connection String.
		type!: string

		// The value for the Connection String.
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

	#site_config: close({
		cors?: matchN(1, [
			_#defs."/$defs/site_config/$defs/cors",
			list.MaxItems(1) & [..._#defs."/$defs/site_config/$defs/cors"],
		])
		ip_restriction?: matchN(1, [
			_#defs."/$defs/site_config/$defs/ip_restriction",
			[..._#defs."/$defs/site_config/$defs/ip_restriction"],
		])
		scm_ip_restriction?: matchN(1, [
			_#defs."/$defs/site_config/$defs/scm_ip_restriction",
			[..._#defs."/$defs/site_config/$defs/scm_ip_restriction"],
		])
		always_on?:                         bool
		app_scale_limit?:                   number
		auto_swap_slot_name?:               string
		dotnet_framework_version?:          string
		elastic_instance_minimum?:          number
		ftps_state?:                        string
		health_check_path?:                 string
		http2_enabled?:                     bool
		ip_restriction_default_action?:     string
		linux_fx_version?:                  string
		min_tls_version?:                   string
		pre_warmed_instance_count?:         number
		runtime_scale_monitoring_enabled?:  bool
		scm_ip_restriction_default_action?: string
		scm_min_tls_version?:               string
		scm_type?:                          string
		scm_use_main_ip_restriction?:       bool
		use_32_bit_worker_process?:         bool
		vnet_route_all_enabled?:            bool
		websockets_enabled?:                bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/site_config/$defs/cors": close({
		// A list of origins that should be allowed to make cross-origin calls.
		allowed_origins?: [...string]

		// Whether credentials are allowed in CORS requests.
		support_credentials?: bool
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
}
