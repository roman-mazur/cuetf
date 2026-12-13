package res

azurerm_management_lock: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_management_lock")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Level to be used for this Lock.
		lock_level!: string

		// The name of the Management Lock.
		name!: string

		// Notes about the lock.
		notes?: string

		// The scope at which the Management Lock should be created.
		scope!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
