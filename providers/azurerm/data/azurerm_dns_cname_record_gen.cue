package data

azurerm_dns_cname_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dns_cname_record")
	close({
		timeouts?: #timeouts

		// The FQDN of the DNS CNAME Record.
		fqdn?: string
		id?:   string

		// The name of the DNS CNAME Record.
		name!: string

		// The target of the CNAME.
		record?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Azure resource ID of the target object from where the DNS resource value is taken.
		target_resource_id?: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl?: number

		// The DNS Zone where the resource exists.
		zone_name!: string
	})

	#timeouts: close({read?: string})
}
