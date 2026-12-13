package res

import "list"

azurerm_storage_discovery_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_discovery_workspace")
	close({
		scope!:    matchN(1, [#scope, list.MaxItems(10) & list.MinItems(1) & [...#scope]])
		timeouts?: #timeouts

		// A description for the Discovery workspace resource.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Discovery workspace.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Storage Discovery pricing plan.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of top-level Azure resource identifiers (Subscription IDs or Resource
		// Group IDs) where Storage Discovery initiates its scan for Storage Accounts.
		// You cannot specify both a subscription and its child Resource Group.
		workspace_roots!: [...string]
	})

	#scope: close({
		// The display name for this scope. Cannot start or end with a number, space, or
		// hyphen, and cannot contain consecutive hyphens or spaces.
		display_name!: string

		// A set of Azure resource type strings to include in this scope.
		resource_types!: [...string]

		// A set of tag keys used to filter resources. Resources with any of these tag
		// keys will be included.
		tag_keys_only?: [...string]

		// A map of tag key-value pairs that resources must have to be included in this scope.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
