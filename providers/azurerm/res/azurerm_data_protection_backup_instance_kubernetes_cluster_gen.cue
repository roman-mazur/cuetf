package res

import "list"

azurerm_data_protection_backup_instance_kubernetes_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_kubernetes_cluster")
	close({
		backup_datasource_parameters?: matchN(1, [
			#backup_datasource_parameters,
			list.MaxItems(1) & [...#backup_datasource_parameters],
		])
		timeouts?:                     #timeouts
		backup_policy_id!:             string
		id?:                           string
		kubernetes_cluster_id!:        string
		location!:                     string
		name!:                         string
		protection_state?:             string
		snapshot_resource_group_name!: string
		vault_id!:                     string
	})

	#backup_datasource_parameters: close({
		cluster_scoped_resources_enabled?: bool
		excluded_namespaces?:              [...string]
		excluded_resource_types?:          [...string]
		included_namespaces?:              [...string]
		included_resource_types?:          [...string]
		label_selectors?:                  [...string]
		volume_snapshot_enabled?:          bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
