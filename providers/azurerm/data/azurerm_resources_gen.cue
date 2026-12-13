package data

azurerm_resources: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_resources")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Resource.
		name?: string

		// A mapping of tags which should be assigned to the resource.
		required_tags?: [string]: string

		// The name of the Resource Group where the Resources are located.
		resource_group_name?: string

		// The Resource Type of the Resources you want to list (e.g.
		// `Microsoft.Network/virtualNetworks`). A resource type's name follows the
		// format: `{resource-provider}/{resource-type}`. The resource type for a Key
		// Vault is `Microsoft.KeyVault/vaults`. A full list of available Resource
		// Providers can be found
		// [here](https://learn.microsoft.com/azure/azure-resource-manager/azure-services-resource-providers).
		// A full list of Resources Types can be found
		// [here](https://learn.microsoft.com/azure/templates/#find-resources).
		type?: string
		resources?: [...close({
			id?:                  string
			location?:            string
			name?:                string
			resource_group_name?: string
			tags?: [string]: string
			type?: string
		})]
	})

	#timeouts: close({read?: string})
}
