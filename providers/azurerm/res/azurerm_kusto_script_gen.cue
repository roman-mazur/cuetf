package res

azurerm_kusto_script: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_script")
	close({
		timeouts?: #timeouts

		// Flag that indicates whether to continue if one of the command fails.
		continue_on_errors_enabled?: bool

		// The ID of the Kusto Database.
		database_id!: string

		// A unique string. If changed the script will be applied again.
		force_an_update_when_value_changed?: string
		id?:                                 string

		// The name which should be used for this Kusto Script.
		name!: string

		// Whether the script caller's permissions remain in effect after the script has finished running.
		principal_permissions_action?: string

		// The SAS token used to access the script.
		sas_token?: string

		// The script content. This property should be used when the script is provided
		// inline and not through file in an SA. Must not be used together with `url`
		// and `sas_token` properties.
		script_content?: string

		// The type of script commands.
		script_level?: string

		// The URL to the KQL script blob file. Must not be used together with
		// scriptContent property. Reference [this
		// documentation](https://learn.microsoft.com/azure/data-explorer/database-script)
		// that describes the commands that are allowed in the script.
		url?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
