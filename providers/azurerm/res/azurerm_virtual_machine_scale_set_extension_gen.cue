package res

import "list"

azurerm_virtual_machine_scale_set_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_scale_set_extension")
	close({
		protected_settings_from_key_vault?: matchN(1, [
			#protected_settings_from_key_vault,
			list.MaxItems(1) & [...#protected_settings_from_key_vault],
		])
		timeouts?: #timeouts

		// Whether the latest version of the Extension should be used at Deployment
		// Time, if one is available. This won't auto-update the extension on existing
		// installation.
		auto_upgrade_minor_version?: bool

		// Whether the Extension should be automatically updated whenever the Publisher
		// releases a new version of this VM Extension.
		automatic_upgrade_enabled?: bool

		// Whether failures from the extension should be suppressed.
		failure_suppression_enabled?: bool

		// A value which, when different to the previous value can be used to force-run
		// the Extension even if the Extension Configuration hasn't changed.
		force_update_tag?: string
		id?:               string

		// The name for the Virtual Machine Scale Set Extension.
		name!: string

		// A JSON String which specifies Sensitive Settings (such as Passwords) for the Extension.
		protected_settings?: string

		// An ordered list of Extension names which this should be provisioned after.
		provision_after_extensions?: [...string]

		// The Publisher of the Extension.
		publisher!: string

		// A JSON String which specifies Settings for the Extension.
		settings?: string

		// The Type of the Extension.
		type!: string

		// The version of the extension to use, available versions can be found using the Azure CLI.
		type_handler_version!: string

		// The ID of the Virtual Machine Scale Set.
		virtual_machine_scale_set_id!: string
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
