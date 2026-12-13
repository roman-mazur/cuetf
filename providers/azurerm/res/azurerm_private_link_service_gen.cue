package res

import "list"

azurerm_private_link_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_link_service")
	close({
		nat_ip_configuration!: matchN(1, [
			#nat_ip_configuration,
			list.MaxItems(8) & list.MinItems(1) & [...#nat_ip_configuration],
		])
		timeouts?: #timeouts

		// A globally unique DNS Name for your Private Link Service. You can use this
		// alias to request a connection to your Private Link Service.
		alias?: string

		// A list of Subscription UUID/GUID's that will be automatically be able to use
		// this Private Link Service.
		auto_approval_subscription_ids?: [...string]

		// The destination IP address of the Private Link Service.
		destination_ip_address?: string

		// List of FQDNs allowed for the Private Link Service.
		fqdns?: [...string]
		id?:    string

		// A list of Frontend IP Configuration IDs from a Standard Load Balancer, where
		// traffic from the Private Link Service should be routed. You can use Load
		// Balancer Rules to direct this traffic to appropriate backend pools where
		// your applications are running.
		load_balancer_frontend_ip_configuration_ids?: [...string]

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Private Link Service.
		name!: string

		// Whether the Private Link Service should support the proxy protocol.
		proxy_protocol_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A list of Subscription UUID/GUID's that will be able to see this Private Link Service.
		visibility_subscription_ids?: [...string]
	})

	#nat_ip_configuration: close({
		// The name which should be used for the NAT IP Configuration.
		name!: string

		// Whether this is the primary IP configuration.
		primary!: bool

		// A Private Static IP Address for this IP Configuration.
		private_ip_address?: string

		// The version of the IP Protocol which should be used. At this time the only.
		private_ip_address_version?: string

		// The ID of the Subnet which should be used for the Private Link Service.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
