package res

azurerm_automation_variable_datetime: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_variable_datetime")
	close({
		timeouts?:                #timeouts
		automation_account_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		description?:         string
		encrypted?:           bool
		id?:                  string
		name!:                string
		value?:               string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
