package data

azurerm_elastic_san: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_elastic_san")
	close({
		timeouts?: #timeouts

		// The base size of the Elastic SAN resource in TiB.
		base_size_in_tib?: number

		// The base size of the Elastic SAN resource in TiB.
		extended_size_in_tib?: number
		id?:                   string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Elastic SAN.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		sku?: [...close({
			name?: string
			tier?: string
		})]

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

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
