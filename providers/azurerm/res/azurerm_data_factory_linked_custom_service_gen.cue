package res

import "list"

azurerm_data_factory_linked_custom_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_custom_service")
	close({
		integration_runtime?: matchN(1, [#integration_runtime, list.MaxItems(1) & [...#integration_runtime]])
		timeouts?:            #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The type of data stores that will be connected to Data Factory. For full list
		// of supported data stores, refer to [Azure Data Factory
		// connector](https://learn.microsoft.com/azure/data-factory/connector-overview).
		// Refer to [Microsoft.DataFactory
		// factories/linkedservices](https://learn.microsoft.com/azure/templates/microsoft.datafactory/factories/linkedservices?pivots=deployment-language-terraform)
		// for the type values syntax.
		type!: string

		// A JSON object that contains the properties of the Data Factory Linked
		// Service. Refer to
		// [datafactory/models.go](https://github.com/hashicorp/terraform-provider-azurerm/blob/main/vendor/github.com/jackofallops/kermit/sdk/datafactory/2018-06-01/datafactory/models.go)
		// for the shape of the expected JSON. For example, the JSON object for
		// `AzureBlobStorage`-typed Linked Service will be unmarshaled into
		// `AzureBlobStorageLinkedServiceTypeProperties struct`.
		type_properties_json!: string
	})

	#integration_runtime: close({
		// The integration runtime reference to associate with the Data Factory Linked Service.
		name!: string

		// A map of parameters to associate with the integration runtime.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
