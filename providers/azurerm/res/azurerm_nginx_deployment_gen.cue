package res

import "list"

azurerm_nginx_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nginx_deployment")
	close({
		auto_scale_profile?: matchN(1, [#auto_scale_profile, [...#auto_scale_profile]])
		frontend_private?:   matchN(1, [#frontend_private, [...#frontend_private]])
		frontend_public?:    matchN(1, [#frontend_public, list.MaxItems(1) & [...#frontend_public]])
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_interface?:  matchN(1, [#network_interface, [...#network_interface]])
		timeouts?:           #timeouts
		web_application_firewall?: matchN(1, [
			#web_application_firewall,
			list.MaxItems(1) & [...#web_application_firewall],
		])

		// The automatic upgrade channel for the NGINX deployment.
		automatic_upgrade_channel?: string

		// The number of NGINX capacity units for this NGINX deployment.
		capacity?: number

		// The dataplane API endpoint of the NGINX Deployment.
		dataplane_api_endpoint?: string

		// The preferred support contact email address for receiving alerts and notifications.
		email?: string
		id?:    string

		// The IP address of the NGINX Deployment.
		ip_address?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this NGINX Deployment.
		name!: string

		// The version of the NGINX Deployment.
		nginx_version?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The NGINX Deployment SKU.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#auto_scale_profile: close({
		// The maximum number of NGINX capacity units for this NGINX Deployment.
		max_capacity!: number

		// The minimum number of NGINX capacity units for this NGINX Deployment.
		min_capacity!: number

		// The name of the autoscaling profile.
		name!: string
	})

	#frontend_private: close({
		// The method for allocating the private IP.
		allocation_method!: string

		// The private IP Address.
		ip_address!: string

		// The Subnet Resource ID for this NGINX Deployment.
		subnet_id!: string
	})

	#frontend_public: close({
		// A list of Public IP Resource IDs for this NGINX Deployment.
		ip_address?: [...string]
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

	#network_interface: close({
		// The Subnet Resource ID for this NGINX Deployment.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#web_application_firewall: close({
		// Whether WAF is enabled/disabled for this NGINX Deployment.
		activation_state_enabled!: bool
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
	})
}
