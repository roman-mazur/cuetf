package res

import "list"

azurerm_elastic_san: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_elastic_san")
	close({
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// The base size of the Elastic SAN resource in TiB.
		base_size_in_tib!: number

		// The extended size of the Elastic SAN resource in TiB.
		extended_size_in_tib?: number
		id?:                   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Elastic SAN resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Total Provisioned IOPS of the Elastic SAN resource.
		total_iops?: number

		// Total Provisioned MBps of the Elastic SAN resource.
		total_mbps?: number

		// Total size of the Elastic SAN resource in TB.
		total_size_in_tib?: number

		// Total size of the provisioned Volumes in GiB.
		total_volume_size_in_gib?: number

		// Total number of volume groups in this Elastic SAN resource.
		volume_group_count?: number

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#sku: close({
		// The SKU name.
		name!: string

		// The SKU tier.
		tier?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
