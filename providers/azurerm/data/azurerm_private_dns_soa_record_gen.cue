package data

azurerm_private_dns_soa_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_soa_record")
	close({
		timeouts?: #timeouts

		// The email contact for the SOA record.
		email?: string

		// The expire time for the SOA record.
		expire_time?: number

		// The FQDN of the Private DNS SOA Record.
		fqdn?: string

		// The domain name of the authoritative name server for the SOA record.
		host_name?: string
		id?:        string

		// The minimum Time To Live for the SOA record. By convention, it is used to
		// determine the negative caching duration.
		minimum_ttl?: number

		// The name of the Private DNS SOA Record.
		name?: string

		// The refresh time for the SOA record.
		refresh_time?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The retry time for the SOA record.
		retry_time?: number

		// The serial number for the SOA record.
		serial_number?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the Private DNS record in seconds.
		ttl?: number

		// The Private DNS Zone where the resource exists.
		zone_name!: string
	})

	#timeouts: close({read?: string})
}
