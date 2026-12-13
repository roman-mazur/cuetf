package res

import "list"

azurerm_dns_zone: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dns_zone")
	close({
		soa_record?: matchN(1, [#soa_record, list.MaxItems(1) & [...#soa_record]])
		timeouts?:   #timeouts
		id?:         string

		// Maximum number of Records in the zone.
		max_number_of_record_sets?: number

		// The name of the DNS Zone.
		name!: string

		// A list of values that make up the NS record for the zone.
		name_servers?: [...string]

		// The number of records already in the zone.
		number_of_record_sets?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#soa_record: close({
		// The email contact for the SOA record.
		email!: string

		// The expire time for the SOA record.
		expire_time?: number

		// The fully qualified domain name.
		fqdn?: string

		// The domain name of the authoritative name server for the SOA record.
		host_name?: string

		// The minimum Time To Live for the SOA record. By convention, it is used to
		// determine the negative caching duration.
		minimum_ttl?: number

		// The refresh time for the SOA record.
		refresh_time?: number

		// The retry time for the SOA record.
		retry_time?: number

		// The serial number for the SOA record.
		serial_number?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time To Live of the SOA Record in seconds.
		ttl?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
