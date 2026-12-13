package res

azurerm_app_service_environment_v3: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_environment_v3")
	close({
		cluster_setting?: matchN(1, [#cluster_setting, [...#cluster_setting]])
		timeouts?:        #timeouts

		// Whether new Private Endpoint Connections should be allowed.
		allow_new_private_endpoint_connections?: bool

		// This ASEv3 should use Dedicated Hosts.
		dedicated_host_count?: number

		// The DNS suffix for this App Service Environment V3.
		dns_suffix?: string

		// The external inbound IP addresses of the App Service Environment V3.
		external_inbound_ip_addresses?: [...string]
		id?:                            string

		// The internal inbound IP addresses of the App Service Environment V3.
		internal_inbound_ip_addresses?: [...string]
		inbound_network_dependencies?: [...close({
			description?:  string
			ip_addresses?: [...string]
			ports?:        [...string]
		})]

		// Which endpoints to serve internally in the Virtual Network for the App Service Environment.
		internal_load_balancing_mode?: string

		// The number of IP SSL addresses reserved for the App Service Environment V3.
		ip_ssl_address_count?: number

		// Outbound addresses of Linux based Apps in this App Service Environment V3.
		linux_outbound_ip_addresses?: [...string]

		// The location where the App Service Environment exists.
		location?: string

		// The name of the App Service Environment.
		name!: string

		// Pricing tier for the front end instances.
		pricing_tier?: string

		// Whether to enable remote debug.
		remote_debugging_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Subnet which the App Service Environment should be connected to.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Outbound addresses of Windows based Apps in this App Service Environment V3.
		windows_outbound_ip_addresses?: [...string]

		// Set to `true` to deploy the ASEv3 with Availability Zones supported. Zonal
		// ASEs can be deployed in some regions, you can refer to [Availability Zone
		// support for App Service
		// Environments](https://learn.microsoft.com/azure/app-service/environment/zone-redundancy).
		// You can only set either `dedicated_host_count` or `zone_redundant` but not
		// both.
		zone_redundant?: bool
	})

	#cluster_setting: close({
		// The name of the Cluster Setting.
		name!: string

		// The value for the Cluster Setting.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
