package res

azurerm_active_directory_domain_service_replica_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_active_directory_domain_service_replica_set")
	close({
		timeouts?: #timeouts

		// A list of subnet IP addresses for the domain controllers in this Replica Set, typically two.
		domain_controller_ip_addresses?: [...string]

		// The ID of the Domain Service for which to create this Replica Set.
		domain_service_id!: string

		// The publicly routable IP address for the domain controllers in this Replica Set.
		external_access_ip_address?: string
		id?:                         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The current service status for the replica set.
		service_status?: string

		// The ID of the subnet in which to place this Replica Set.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
