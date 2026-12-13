package res

azurerm_spring_cloud_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_storage")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Spring Cloud Storage.
		name!: string

		// The ID of the Spring Cloud Service where the Spring Cloud Storage should exist.
		spring_cloud_service_id!: string

		// The access key of the Azure Storage Account.
		storage_account_key!: string

		// The account name of the Azure Storage Account.
		storage_account_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
