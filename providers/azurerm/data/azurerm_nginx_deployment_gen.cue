package data

azurerm_nginx_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_nginx_deployment")
	close({
		timeouts?: #timeouts
		auto_scale_profile?: [...close({
			max_capacity?: number
			min_capacity?: number
			name?:         string
		})]

		// The automatic upgrade channel for this NGINX deployment.
		automatic_upgrade_channel?: string

		// The number of NGINX capacity units for this NGINX Deployment.
		capacity?: number

		// The dataplane API endpoint of the NGINX Deployment.
		dataplane_api_endpoint?: string

		// Preferred email associated with the NGINX Deployment.
		email?: string

		// The IP address of the NGINX Deployment.
		ip_address?: string
		frontend_private?: [...close({
			allocation_method?: string
			ip_address?:        string
			subnet_id?:         string
		})]

		// The Azure Region in which the resource exists.
		location?:        string
		frontend_public?: [...close({ip_address?: [...string]})]

		// The name of this NGINX Deployment.
		name!: string
		id?:   string

		// NGINX version of the Deployment.
		nginx_version?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The NGINX Deployment SKU.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		network_interface?: [...close({subnet_id?: string})]
		web_application_firewall?: [...close({
			activation_state_enabled?: bool
			status?: [...close({
				attack_signatures_package?: [...close({
					revision_datetime?: string
					version?:           string
				})]
				bot_signatures_package?: [...close({
					revision_datetime?: string
					version?:           string
				})]
				component_versions?: [...close({
					waf_engine_version?: string
					waf_nginx_version?:  string
				})]
				threat_campaigns_package?: [...close({
					revision_datetime?: string
					version?:           string
				})]
			})]
		})]
	})

	#timeouts: close({read?: string})
}
