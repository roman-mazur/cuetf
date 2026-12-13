package res

import "list"

azurerm_private_dns_zone: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_zone")
	close({
		soa_record?: matchN(1, [#soa_record, list.MaxItems(1) & [...#soa_record]])
		timeouts?:   #timeouts
		id?:         string

		// The maximum number of record sets that can be created in this Private DNS zone.
		max_number_of_record_sets?: number

		// The maximum number of Virtual Networks that can be linked to this Private DNS zone.
		max_number_of_virtual_network_links?: number

		// The maximum number of Virtual Networks that can be linked to this Private DNS
		// zone with registration enabled.
		max_number_of_virtual_network_links_with_registration?: number

		// The name of the Private DNS Zone.
		name!: string

		// The current number of record sets in this Private DNS zone.
		number_of_record_sets?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_group_name!: string
	})

	#soa_record: close({
		// The email contact for the SOA record.
		email!: string

		// The expire time for the SOA record.
		expire_time?: number

		// The fully qualified domain name of the Record Set.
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
