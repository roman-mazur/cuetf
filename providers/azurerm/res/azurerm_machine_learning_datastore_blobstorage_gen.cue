package res

azurerm_machine_learning_datastore_blobstorage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_datastore_blobstorage")
	close({
		timeouts?:    #timeouts
		account_key?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		description?:                string
		id?:                         string
		is_default?:                 bool
		name!:                       string
		service_data_auth_identity?: string
		shared_access_signature?:    string
		storage_container_id!:       string
		workspace_id!:               string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
