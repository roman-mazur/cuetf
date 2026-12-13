package res

import "list"

azurerm_dns_mx_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dns_mx_record")
	close({
		record!:   matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?: #timeouts

		// The FQDN of the DNS MX Record.
		fqdn?: string
		id?:   string

		// The name of the DNS MX Record.
		name?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl!: number

		// The DNS Zone where the resource exists.
		zone_name!: string
	})

	#record: close({
		// The mail server responsible for the domain covered by the MX record.
		exchange!: string

		// String representing the `preference` value of the MX records. Records with
		// lower preference value take priority.
		preference!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
