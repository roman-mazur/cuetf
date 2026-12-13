package res

azurerm_data_factory_linked_service_data_lake_storage_gen2: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_data_lake_storage_gen2")
	close({
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The Service Principal ID with which to authenticate against the Azure Data
		// Lake Storage Gen2 account. Incompatible with `storage_account_key` and
		// `use_managed_identity`.
		service_principal_id?: string

		// The Service Principal key with which to authenticate against the Azure Data
		// Lake Storage Gen2 account.
		service_principal_key?: string

		// The Storage Account Key with which to authenticate against the Azure Data
		// Lake Storage Gen2 account. Incompatible with `service_principal_id`,
		// `service_principal_key`, `tenant` and `use_managed_identity`.
		storage_account_key?: string

		// The tenant ID or name in which the Service Principal exists to authenticate
		// against the Azure Data Lake Storage Gen2 account.
		tenant?: string

		// The endpoint for the Azure Data Lake Storage Gen2 service.
		url!: string

		// Whether to use the Data Factory's Managed Identity to authenticate against
		// the Azure Data Lake Storage Gen2 account. Incompatible with
		// `service_principal_id`, `service_principal_key`, `tenant` and
		// `storage_account_key`.
		use_managed_identity?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
