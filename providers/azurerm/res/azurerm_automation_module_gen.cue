package res

import "list"

azurerm_automation_module: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_module")
	close({
		module_link!: matchN(1, [#module_link, list.MaxItems(1) & list.MinItems(1) & [...#module_link]])
		timeouts?:    #timeouts

		// The name of the Automation Account in which the Module is created.
		automation_account_name!: string
		id?:                      string

		// The name of the Module.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#module_link: close({
		hash?: matchN(1, [
			_#defs."/$defs/module_link/$defs/hash",
			list.MaxItems(1) & [..._#defs."/$defs/module_link/$defs/hash"],
		])

		// The URI of the module content (zip or nupkg).
		uri!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/module_link/$defs/hash": close({
		// The algorithm used for the hash content.
		algorithm!: string

		// The hash value of the content.
		value!: string
	})
}
