package data

azurerm_container_app_environment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_app_environment")
	close({
		timeouts?: #timeouts

		// The ID of the Custom Domain Verification for this Container App Environment.
		custom_domain_verification_id?: string

		// This is generated at creation time to be globally unique.
		default_domain?: string

		// The network addressing in which the Container Apps in this Container App
		// Environment will reside in CIDR notation.
		docker_bridge_cidr?: string
		id?:                 string

		// The ID of the Subnet in use by the Container Apps Control Plane.
		infrastructure_subnet_id?: string

		// Whether the Container App Environment operates in Internal Load Balancing Mode.
		internal_load_balancer_enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Log Analytics Workspace this Container Apps Managed Environment is linked to.
		log_analytics_workspace_name?: string

		// The name of the Container Apps Managed Environment.
		name!: string

		// The IP range, in CIDR notation, that is reserved for environment infrastructure IP addresses.
		platform_reserved_cidr?: string

		// The IP address from the IP range defined by `platform_reserved_cidr` that is
		// reserved for the internal DNS server.
		platform_reserved_dns_ip_address?: string

		// The public network access setting for this Container App Environment.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Static IP address of the Environment.
		static_ip_address?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
