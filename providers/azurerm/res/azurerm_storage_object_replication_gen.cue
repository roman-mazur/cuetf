package res

import "list"

azurerm_storage_object_replication: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_object_replication")
	close({
		rules!:    matchN(1, [#rules, list.MinItems(1) & [...#rules]])
		timeouts?: #timeouts

		// The ID of the Object Replication in the destination Storage Account.
		destination_object_replication_id?: string

		// The ID of the destination Storage Account.
		destination_storage_account_id!: string
		id?:                             string

		// Whether metrics are enabled for this object replication.
		metrics_enabled?: bool

		// The ID of the Object Replication in the source Storage Account.
		source_object_replication_id?: string

		// The ID of the source Storage Account.
		source_storage_account_id!: string
	})

	#rules: close({
		// The time after which the Block Blobs created will be copies to the destination.
		copy_blobs_created_after?: string

		// The destination Storage Container name.
		destination_container_name!: string

		// A list of filters prefixes, the blobs whose names begin with which will be replicated.
		filter_out_blobs_with_prefix?: [...string]
		name?:                         string

		// The source Storage Container name.
		source_container_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
