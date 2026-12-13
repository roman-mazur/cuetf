package res

import "list"

azurerm_subnet_service_endpoint_storage_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subnet_service_endpoint_storage_policy")
	close({
		definition?: matchN(1, [#definition, list.MaxItems(2) & [...#definition]])
		timeouts?:   #timeouts
		id?:         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Subnet Service Endpoint Storage Policy.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#definition: close({
		// The description of this Subnet Service Endpoint Storage Policy Definition.
		description?: string

		// The name which should be used for this Subnet Service Endpoint Storage Policy Definition.
		name!: string

		// The type of service resources. When the `service_resources` property contains
		// resource IDs, this property must be `Microsoft.Storage`. When the
		// `service_resources` property contains Aliases, this property must be
		// `Global`.
		service?: string

		// A list of resources or aliases that this Subnet Service Endpoint Storage
		// Policy Definition applies to.
		service_resources!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
