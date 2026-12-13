package res

azurerm_storage_container_immutability_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_container_immutability_policy")
	close({
		timeouts?: #timeouts
		id?:       string

		// The time interval in days that the data needs to be kept in a non-erasable
		// and non-modifiable state.
		immutability_period_in_days!: number

		// Whether to lock this immutability policy. Cannot be set to `false` once the
		// policy has been locked.
		locked?: bool

		// Whether to allow protected append writes to block and append blobs to the
		// container. Cannot be set with `protected_append_writes_enabled`.
		protected_append_writes_all_enabled?: bool

		// Whether to allow protected append writes to append blobs to the container.
		// Cannot be set with `protected_append_writes_all_enabled`.
		protected_append_writes_enabled?: bool

		// The Resource Manager ID of the Storage Container where this Immutability
		// Policy should be applied.
		storage_container_resource_manager_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
