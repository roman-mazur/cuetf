package res

azurerm_arc_machine_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_machine_extension")
	close({
		timeouts?: #timeouts

		// The ID of the Hybrid Compute Machine Extension.
		arc_machine_id!: string

		// Whether the extension should be automatically upgraded by the platform if
		// there is a newer version available.
		automatic_upgrade_enabled?: bool

		// How the extension handler should be forced to update even if the extension
		// configuration has not changed.
		force_update_tag?: string
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Hybrid Compute Machine Extension.
		name!: string

		// JSON formatted protected settings for the extension.
		protected_settings?: string

		// The name of the extension handler publisher, such as `Microsoft.Azure.Monitor`.
		publisher!: string

		// JSON formatted public settings for the extension.
		settings?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of the extension. For example `CustomScriptExtension` or `AzureMonitorLinuxAgent`.
		type!: string

		// The version of the script handler.
		type_handler_version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
