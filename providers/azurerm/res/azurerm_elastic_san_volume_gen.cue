package res

import "list"

azurerm_elastic_san_volume: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_elastic_san_volume")
	close({
		create_source?: matchN(1, [#create_source, list.MaxItems(1) & [...#create_source]])
		timeouts?:      #timeouts
		id?:            string

		// The name of this Elastic SAN Volume.
		name!: string

		// The size of the Elastic SAN Volume in GiB. The size should be within the
		// remaining capacity of the parent Elastic SAN.
		size_in_gib!: number

		// The iSCSI Target IQN of the Elastic SAN Volume.
		target_iqn?: string

		// The iSCSI Target Portal Host Name of the Elastic SAN Volume.
		target_portal_hostname?: string

		// The iSCSI Target Portal Port of the Elastic SAN Volume.
		target_portal_port?: number

		// The ID of the Volume Group.
		volume_group_id!: string

		// The UUID of the Elastic SAN Volume.
		volume_id?: string
	})

	#create_source: close({
		// The ID of the source to create the Elastic SAN Volume from.
		source_id!: string

		// The type of the source to create the Elastic SAN Volume from.
		source_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
