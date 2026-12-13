package res

import "list"

azurerm_dns_srv_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dns_srv_record")
	close({
		record!:   matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?: #timeouts

		// The FQDN of the DNS SRV Record.
		fqdn?: string
		id?:   string

		// The name of the DNS SRV Record.
		name!: string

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
		// Port the service is listening on.
		port!: number

		// Priority of the SRV record.
		priority!: number

		// FQDN of the service.
		target!: string

		// Weight of the SRV record.
		weight!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
