package res

import "list"

azurerm_search_service_datasource_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_search_service_datasource_blob")
	close({
		encryption_key?:               matchN(1, [#encryption_key, list.MaxItems(1) & [...#encryption_key]])
		timeouts?:                     #timeouts
		connection_string_wo!:         string
		connection_string_wo_version!: number
		container_name!:               string
		container_query?:              string
		description?:                  string
		id?:                           string
		name!:                         string
		search_service_endpoint!:      string
		soft_delete_column_name?:      string
		soft_delete_marker_value?:     string
	})

	#encryption_key: close({
		client_id?:        string
		client_secret?:    string
		key_vault_key_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
