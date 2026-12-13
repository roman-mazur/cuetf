package res

import "list"

azurerm_private_dns_txt_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_txt_record")
	close({
		record!:   matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?: #timeouts

		// The FQDN of the DNS TXT Record.
		fqdn?: string
		id?:   string

		// The name of the DNS TXT Record.
		name!: string

		// The ID of the Private DNS Zone where the resource exists.
		private_dns_zone_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live (TTL) of the DNS record in seconds.
		ttl!: number
	})

	#record: close({
		// The value of the TXT record.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
