package res

import "list"

azurerm_private_dns_mx_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_mx_record")
	close({
		record!:   matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?: #timeouts

		// The FQDN of the DNS MX Record.
		fqdn?: string
		id?:   string

		// The name of the DNS MX Record.
		name?: string

		// The ID of the Private DNS Zone where the resource exists.
		private_dns_zone_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl!: number
	})

	#record: close({
		// The FQDN of the exchange the MX record points to.
		exchange!: string

		// The preference of the MX record.
		preference!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
