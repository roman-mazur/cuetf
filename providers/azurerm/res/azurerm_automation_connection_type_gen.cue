package res

import "list"

azurerm_automation_connection_type: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_connection_type")
	close({
		field!:    matchN(1, [#field, list.MinItems(1) & [...#field]])
		timeouts?: #timeouts

		// The name of the Automation Account in which the Connection is created.
		automation_account_name!: string
		id?:                      string

		// Whether the connection type is global.
		is_global?: bool

		// The name which should be used for this Automation Connection Type.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#field: close({
		// Whether to set the isEncrypted flag of the connection field definition.
		is_encrypted?: bool

		// Whether to set the isOptional flag of the connection field definition.
		is_optional?: bool

		// The name which should be used for this connection field definition.
		name!: string

		// The type of the connection field definition.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
