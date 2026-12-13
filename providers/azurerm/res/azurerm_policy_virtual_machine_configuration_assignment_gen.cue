package res

import "list"

azurerm_policy_virtual_machine_configuration_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_policy_virtual_machine_configuration_assignment")
	close({
		configuration!: matchN(1, [#configuration, list.MaxItems(1) & list.MinItems(1) & [...#configuration]])
		timeouts?:      #timeouts
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Guest Configuration that will be assigned in this Guest Configuration Assignment.
		name!: string

		// The resource ID of the Policy Virtual Machine which this Guest Configuration
		// Assignment should apply to.
		virtual_machine_id!: string
	})

	#configuration: close({
		parameter?: matchN(1, [
			_#defs."/$defs/configuration/$defs/parameter",
			[..._#defs."/$defs/configuration/$defs/parameter"],
		])

		// The assignment type for the Guest Configuration Assignment.
		assignment_type?: string

		// The content hash for the Guest Configuration package.
		content_hash?: string

		// The content URI where the Guest Configuration package is stored.
		content_uri?: string

		// The version of the Guest Configuration that will be assigned in this Guest
		// Configuration Assignment.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/configuration/$defs/parameter": close({
		// The name of the configuration parameter to check.
		name!: string

		// The value to check the configuration parameter with.
		value!: string
	})
}
