package res

azurerm_security_center_setting: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_setting")
	close({
		timeouts?: #timeouts

		// Boolean flag to enable/disable data access.
		enabled!: bool
		id?:      string

		// The setting to manage.
		setting_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
