package res

azurerm_managed_redis_geo_replication: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_redis_geo_replication")
	close({
		timeouts?: #timeouts
		id?:       string

		// A set of other Managed Redis IDs to link together in the geo-replication
		// group. The ID of this Managed Redis is always included by default and does
		// not need to be provided here. Can contain up to 4 Managed Redis IDs, making
		// up a group of 5 in total. All Managed Redis must have the same
		// `geo_replication_group_name` configured. Once linked, the geo-replication
		// state of all Managed Redis will be updated.
		linked_managed_redis_ids!: [...string]

		// The ID of the Managed Redis through which geo-replication group will be
		// managed. Linking is reciprocal, if A is linked to B, both A and B will have
		// the same linking state. There is no need to have duplicate
		// `azurerm_managed_redis_geo_replication` resources for each.
		managed_redis_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
