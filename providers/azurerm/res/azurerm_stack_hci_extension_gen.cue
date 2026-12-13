package res

azurerm_stack_hci_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_extension")
	close({
		timeouts?: #timeouts

		// The ID of the Azure Stack HCI Cluster Arc Setting.
		arc_setting_id!: string

		// Whether the extension should use a newer minor version if one is available at
		// deployment time. Once deployed, however, the extension will not upgrade
		// minor versions unless redeployed, even with this property set to true.
		auto_upgrade_minor_version_enabled?: bool

		// Whether the extension should be automatically upgraded by the platform if
		// there is a newer version available.
		automatic_upgrade_enabled?: bool
		id?:                        string

		// The name which should be used for this Azure Stack HCI Extension.
		name!: string

		// The JSON formatted protected settings for the extension.
		protected_settings?: string

		// The name of the extension handler publisher, such as `Microsoft.Azure.Monitor`.
		publisher!: string

		// The JSON formatted public settings for the extension.
		settings?: string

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
