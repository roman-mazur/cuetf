package res

import "list"

azurerm_data_factory_custom_dataset: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_custom_dataset")
	close({
		linked_service!: matchN(1, [#linked_service, list.MaxItems(1) & list.MinItems(1) & [...#linked_service]])
		timeouts?:       #timeouts

		// A map of additional properties to associate with the Data Factory Dataset.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Dataset.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Dataset with.
		data_factory_id!: string

		// The description for the Data Factory Dataset.
		description?: string

		// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
		folder?: string
		id?:     string

		// The name of the Data Factory Dataset. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Dataset.
		parameters?: [string]: string

		// A JSON object that contains the schema of the Data Factory Dataset.
		schema_json?: string

		// The type of dataset that will be associated with Data Factory.
		type!: string

		// A JSON object that contains the properties of the Data Factory Dataset. Refer
		// to
		// [datafactory/models.go](https://github.com/hashicorp/terraform-provider-azurerm/blob/main/vendor/github.com/jackofallops/kermit/sdk/datafactory/2018-06-01/datafactory/models.go)
		// for the shape of the expected JSON. For example, the JSON object for
		// `AzureBlob`-typed Dataset will be unmarshaled into
		// `AzureBlobDatasetTypeProperties struct`.
		type_properties_json!: string
	})

	#linked_service: close({
		// The name of the Data Factory Linked Service.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
