package res

azurerm_dns_ptr_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dns_ptr_record")
	close({
		timeouts?: #timeouts

		// The FQDN of the DNS PTR Record.
		fqdn?: string
		id?:   string

		// The name of the DNS PTR Record.
		name!: string

		// List of Fully Qualified Domain Names.
		records!: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl!: number

		// The DNS Zone where the resource exists.
		zone_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
