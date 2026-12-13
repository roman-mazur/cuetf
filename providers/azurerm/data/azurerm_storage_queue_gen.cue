package data

azurerm_storage_queue: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_queue")
	close({
		timeouts?: #timeouts
		id?:       string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name of the Queue.
		name!: string

		// The ID of the Storage Account where the Queue exists.
		storage_account_id!: string

		// The data plane URL of the Storage Queue in the format of `<storage queue
		// endpoint>/<queue name>`. E.g.
		// `https://example.queue.core.windows.net/queue1`.
		url?: string
	})

	#timeouts: close({read?: string})
}
