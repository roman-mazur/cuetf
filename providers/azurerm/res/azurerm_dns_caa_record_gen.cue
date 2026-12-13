package res

import "list"

azurerm_dns_caa_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dns_caa_record")
	close({
		record!:   matchN(1, [#record, list.MinItems(1) & [...#record]])
		timeouts?: #timeouts

		// The FQDN of the DNS CAA Record.
		fqdn?: string
		id?:   string

		// The name of the DNS CAA Record. If you are creating the record in the apex of
		// the zone use `"@"` as the name.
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
		// Extensible CAA flags, currently only 1 is implemented to set the issuer critical flag.
		flags!: number

		// A property tag, options are `issue`, `issuewild`, `iodef`, and `contactemail`.
		tag!: string

		// A property value such as a registrar domain.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
