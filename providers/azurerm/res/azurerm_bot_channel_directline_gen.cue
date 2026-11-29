package res

import "list"

azurerm_bot_channel_directline: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_directline")
	close({
		site!:                matchN(1, [#site, list.MinItems(1) & [...#site]])
		timeouts?:            #timeouts
		bot_name!:            string
		extension_key_1?:     string
		extension_key_2?:     string
		id?:                  string
		location!:            string
		resource_group_name!: string
	})

	#site: close({
		enabled?:                         bool
		endpoint_parameters_enabled?:     bool
		enhanced_authentication_enabled?: bool
		id?:                              string
		key?:                             string
		key2?:                            string
		name!:                            string
		storage_enabled?:                 bool
		trusted_origins?:                 [...string]
		user_upload_enabled?:             bool
		v1_allowed?:                      bool
		v3_allowed?:                      bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
