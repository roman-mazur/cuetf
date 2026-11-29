package res

import "list"

azurerm_private_dns_mx_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_mx_record")
	close({
		record!:              matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?:            #timeouts
		fqdn?:                string
		id?:                  string
		name?:                string
		private_dns_zone_id!: string
		tags?: [string]: string
		ttl!: number
	})

	#record: close({
		exchange!:   string
		preference!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
