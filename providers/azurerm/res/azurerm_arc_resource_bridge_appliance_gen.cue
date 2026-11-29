package res

import "list"

azurerm_arc_resource_bridge_appliance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_resource_bridge_appliance")
	close({
		identity!:                matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?:                #timeouts
		distro!:                  string
		id?:                      string
		infrastructure_provider!: string
		location!:                string
		name!:                    string
		public_key_base64?:       string
		resource_group_name!:     string
		tags?: [string]: string
	})

	#identity: close({
		principal_id?: string
		tenant_id?:    string
		type!:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
