package res

azurerm_private_dns_cname_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_cname_record")
	close({
		timeouts?: #timeouts

		// The FQDN of the DNS CNAME Record.
		fqdn?: string
		id?:   string

		// The name of the DNS CNAME Record.
		name!: string

		// The ID of the Private DNS Zone where the resource exists.
		private_dns_zone_id!: string

		// The target of the CNAME.
		record!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
