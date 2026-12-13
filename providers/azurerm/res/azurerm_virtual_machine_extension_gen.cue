package res

import "list"

azurerm_virtual_machine_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_extension")
	close({
		protected_settings_from_key_vault?: matchN(1, [
			#protected_settings_from_key_vault,
			list.MaxItems(1) & [...#protected_settings_from_key_vault],
		])
		timeouts?: #timeouts

		// Whether the platform deploys the latest minor version update to the
		// `type_handler_version` specified.
		auto_upgrade_minor_version?: bool

		// Whether the Extension should be automatically updated whenever the Publisher
		// releases a new version of this VM Extension.
		automatic_upgrade_enabled?: bool

		// Whether failures from the extension should be suppressed.
		failure_suppression_enabled?: bool
		id?:                          string

		// The name of the Virtual Machine Extension.
		name!: string

		// The protected_settings passed to the extension, like settings, these are
		// specified as a JSON object in a string.
		protected_settings?: string

		// The collection of extension names after which this extension needs to be provisioned.
		provision_after_extensions?: [...string]

		// The publisher of the extension, available publishers can be found by using the Azure CLI.
		publisher!: string

		// The settings passed to the extension, these are specified as a JSON object in a string.
		settings?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of extension, available types for a publisher can be found using the Azure CLI.
		type!: string

		// The version of the extension to use, available versions can be found using the Azure CLI.
		type_handler_version!: string

		// The ID of the Virtual Machine.
		virtual_machine_id!: string
	})

	#protected_settings_from_key_vault: close({
		// The URL to the Key Vault Secret which stores the protected settings.
		secret_url!: string

		// The ID of the Key Vault.
		source_vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
