package data

azurerm_private_link_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_link_service")
	close({
		timeouts?: #timeouts

		// The alias is a globally unique name for your Private Link Service which Azure
		// generates for you. Your can use this alias to request a connection to your
		// Private Link Service.
		alias?: string

		// The list of subscription(s) globally unique identifiers that will be auto
		// approved to use the Private Link Service.
		auto_approval_subscription_ids?: [...string]

		// The destination IP address of the Private Link Service.
		destination_ip_address?: string

		// List of FQDNs allowed for the Private Link Service.
		fqdns?: [...string]
		id?:    string

		// The list of Standard Load Balancer (SLB) resource IDs. The Private Link
		// Service is tied to the frontend IP address of an SLB. All traffic destined
		// for the Private Link Service will reach the frontend of the SLB. You can
		// configure SLB rules to direct this traffic to appropriate backend pools
		// where your applications are running.
		load_balancer_frontend_ip_configuration_ids?: [...string]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Private Link Service.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		nat_ip_configuration?: [...close({
			name?:                       string
			primary?:                    bool
			private_ip_address?:         string
			private_ip_address_version?: string
			subnet_id?:                  string
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		proxy_protocol_enabled?: bool

		// The list of subscription(s) globally unique identifiers (GUID) that will be
		// able to see the Private Link Service.
		visibility_subscription_ids?: [...string]
	})

	#timeouts: close({read?: string})
}
