package res

import "list"

azurerm_monitor_scheduled_query_rules_log: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_scheduled_query_rules_log")
	close({
		criteria!:                matchN(1, [#criteria, list.MaxItems(1) & list.MinItems(1) & [...#criteria]])
		timeouts?:                #timeouts
		authorized_resource_ids?: [...string]
		data_source_id!:          string
		description?:             string
		enabled?:                 bool
		id?:                      string
		location!:                string
		name!:                    string
		resource_group_name!:     string
		tags?: [string]: string
	})

	#criteria: close({
		dimension!: matchN(1, [
			_#defs."/$defs/criteria/$defs/dimension",
			list.MinItems(1) & [..._#defs."/$defs/criteria/$defs/dimension"],
		])
		metric_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/criteria/$defs/dimension": close({
		name!:     string
		operator?: string
		values!:   [...string]
	})
}
