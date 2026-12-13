package data

azurerm_dns_mx_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dns_mx_record")
	close({
		timeouts?: #timeouts

		// The FQDN of the DNS MX Record.
		fqdn?: string
		id?:   string

		// The name of the DNS MX Record.
		name?: string

		// A list of values that make up the MX record.
		record?: [...close({
			exchange?:   string
			preference?: string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl?: number

		// The DNS Zone where the resource exists.
		zone_name!: string
	})

	#timeouts: close({read?: string})
}
