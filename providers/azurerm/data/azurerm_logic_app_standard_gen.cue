package data

azurerm_logic_app_standard: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_logic_app_standard")
	close({
		timeouts?: #timeouts

		// The ID of the App Service Plan.
		app_service_plan_id?: string

		// A map of key-value pairs for [App
		// Settings](https://learn.microsoft.com/azure/azure-functions/functions-app-settings)
		// and custom values.
		app_settings?: [string]: string

		// Controls the allowed range for bundle versions.
		bundle_version?: string

		// Whether the Logic App sends session affinity cookies, which route client
		// requests in the same session to the same instance.
		client_affinity_enabled?: bool

		// The mode of the Logic App's client certificates requirement for incoming requests.
		client_certificate_mode?: string
		connection_string?: [...close({
			name?:  string
			type?:  string
			value?: string
		})]

		// The custom domain verification of the Logic App.
		custom_domain_verification_id?: string

		// Whether the Logic App is enabled.
		enabled?:          bool
		default_hostname?: string

		// Whether the default FTP basic authentication publishing profile is enabled.
		ftp_publish_basic_authentication_enabled?: bool

		// Whether the Logic App can only be accessed via HTTPS.
		https_only?: bool

		// The kind of the Logic App.
		kind?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Logic App.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The outbound IP addresses of the Logic App.
		outbound_ip_addresses?: string

		// The possible outbound IP addresses of the Logic App.
		possible_outbound_ip_addresses?: string

		// Whether Public Network Access is enabled.
		public_network_access?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Whether the default SCM basic authentication publishing profile is enabled.
		scm_publish_basic_authentication_enabled?: bool

		// The access key which will be used to access the backend Storage Account for the Logic App.
		storage_account_access_key?: string

		// The backend Storage Account name which will be used by this Logic App (e.g.
		// for Stateful workflows data).
		storage_account_name?: string

		// The name of the share used by the Logic App.
		storage_account_share_name?: string

		// The Key Vault Secret ID, optionally including version, that contains the
		// connection string to the backend Storage Account for the Logic App.
		storage_key_vault_secret_id?: string
		site_config?: [...close({
			always_on?:           bool
			app_scale_limit?:     number
			auto_swap_slot_name?: string
			cors?: [...close({
				allowed_origins?:     [...string]
				support_credentials?: bool
			})]
			dotnet_framework_version?: string
			elastic_instance_minimum?: number
			ftps_state?:               string
			health_check_path?:        string
			http2_enabled?:            bool
			ip_restriction?: [...close({
				action?: string
				headers?: [...close({
					x_azure_fdid?:      [...string]
					x_fd_health_probe?: [...string]
					x_forwarded_for?:   [...string]
					x_forwarded_host?:  [...string]
				})]
				ip_address?:                string
				name?:                      string
				priority?:                  number
				service_tag?:               string
				virtual_network_subnet_id?: string
			})]
			ip_restriction_default_action?:    string
			linux_fx_version?:                 string
			min_tls_version?:                  string
			pre_warmed_instance_count?:        number
			runtime_scale_monitoring_enabled?: bool
			scm_ip_restriction?: [...close({
				action?: string
				headers?: [...close({
					x_azure_fdid?:      [...string]
					x_fd_health_probe?: [...string]
					x_forwarded_for?:   [...string]
					x_forwarded_host?:  [...string]
				})]
				ip_address?:                string
				name?:                      string
				priority?:                  number
				service_tag?:               string
				virtual_network_subnet_id?: string
			})]
			scm_ip_restriction_default_action?: string
			scm_min_tls_version?:               string
			scm_type?:                          string
			scm_use_main_ip_restriction?:       bool
			use_32_bit_worker_process?:         bool
			vnet_route_all_enabled?:            bool
			websockets_enabled?:                bool
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		site_credential?: [...close({
			password?: string
			username?: string
		})]

		// Whether the Logic App uses the bundled extension package.
		use_extension_bundle?: bool

		// The runtime version associated with the Logic App.
		version?: string

		// The subnet ID for the Logic App.
		virtual_network_subnet_id?: string
	})

	#timeouts: close({read?: string})
}
