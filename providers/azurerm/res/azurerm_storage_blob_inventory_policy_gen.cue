package res

import "list"

azurerm_storage_blob_inventory_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_blob_inventory_policy")
	close({
		rules!:    matchN(1, [#rules, list.MinItems(1) & [...#rules]])
		timeouts?: #timeouts
		id?:       string

		// The ID of the Storage Account.
		storage_account_id!: string
	})

	#rules: close({
		filter?: matchN(1, [
			_#defs."/$defs/rules/$defs/filter",
			list.MaxItems(1) & [..._#defs."/$defs/rules/$defs/filter"],
		])

		// The format of the inventory files.
		format!: string

		// The name which should be used for this Blob Inventory Policy Rule.
		name!: string

		// The inventory schedule applied by this rule.
		schedule!: string

		// A list of fields to be included in the inventory. See the [Azure API
		// reference](https://learn.microsoft.com/rest/api/storagerp/blob-inventory-policies/create-or-update#blobinventorypolicydefinition)
		// for all the supported fields.
		schema_fields!: [...string]

		// The scope of the inventory for this rule.
		scope!: string

		// The Storage Container name to store the blob inventory files for this rule.
		storage_container_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rules/$defs/filter": close({
		// A set of blob types. The Storage Account with `is_hns_enabled` is `true`
		// doesn't support `pageBlob`.
		blob_types!: [...string]

		// The number of days in the past to filter blob creation time.
		created_within_days?: number

		// A set of strings for blob prefixes to be excluded. Maximum of 10 blob prefixes.
		exclude_prefixes?: [...string]

		// Whether to include blob versions in the blob inventory.
		include_blob_versions?: bool

		// Whether to include deleted blobs in the blob inventory.
		include_deleted?: bool

		// Whether to include blob snapshots in the blob inventory.
		include_snapshots?: bool

		// A set of strings for blob prefixes to be matched.
		prefix_match?: [...string]
	})
}
