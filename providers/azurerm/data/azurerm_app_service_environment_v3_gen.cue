package data

azurerm_app_service_environment_v3: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_app_service_environment_v3")
	close({
		timeouts?: #timeouts

		// Whether new Private Endpoint Connections are allowed.
		allow_new_private_endpoint_connections?: bool
		cluster_setting?: [...close({
			name?:  string
			value?: string
		})]

		// The number of Dedicated Hosts used by this ASEv3.
		dedicated_host_count?: number

		// The DNS suffix for this App Service Environment V3.
		dns_suffix?: string

		// The external inbound IP addresses of the App Service Environment V3.
		external_inbound_ip_addresses?: [...string]

		// The internal inbound IP addresses of the App Service Environment V3.
		internal_inbound_ip_addresses?: [...string]
		id?:                            string

		// The Internal Load Balancing Mode of this ASEv3.
		internal_load_balancing_mode?: string
		inbound_network_dependencies?: [...close({
			description?:  string
			ip_addresses?: [...string]
			ports?:        [...string]
		})]

		// The number of IP SSL addresses reserved for the App Service Environment V3.
		ip_ssl_address_count?: number

		// The list of Outbound IP Addresses of Linux based Apps in this App Service Environment V3.
		linux_outbound_ip_addresses?: [...string]

		// The location where the App Service Environment exists.
		location?: string

		// The name of this v3 App Service Environment.
		name!: string

		// Pricing tier for the front end instances.
		pricing_tier?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the v3 App Service Environment Subnet.
		subnet_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		remote_debugging_enabled?: bool

		// Outbound addresses of Windows based Apps in this App Service Environment V3.
		windows_outbound_ip_addresses?: [...string]
		zone_redundant?:                bool
	})

	#timeouts: close({read?: string})
}
