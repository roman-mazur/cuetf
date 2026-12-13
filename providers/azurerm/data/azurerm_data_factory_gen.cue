package data

azurerm_data_factory: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_data_factory")
	close({
		timeouts?: #timeouts
		github_configuration?: [...close({
			account_name?:    string
			branch_name?:     string
			git_url?:         string
			last_commit_id?:  string
			repository_name?: string
			root_folder?:     string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of this Azure Data Factory.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		vsts_configuration?: [...close({
			account_name?:    string
			branch_name?:     string
			project_name?:    string
			repository_name?: string
			root_folder?:     string
			tenant_id?:       string
		})]
	})

	#timeouts: close({read?: string})
}
