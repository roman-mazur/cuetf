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
		timeouts?: #timeouts

		// The ID of the Backup Policy.
		backup_policy_id!: string
		id?:               string

		// The ID of the Kubernetes Cluster.
		kubernetes_cluster_id!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Backup Instance Kubernetes Cluster.
		name!: string

		// The protection state of the Backup Instance Kubernetes Cluster.
		protection_state?: string

		// The name of the resource group in which to create the resource.
		snapshot_resource_group_name!: string

		// The ID of the Backup Vault within which the Backup Instance Kubernetes Cluster should exist.
		vault_id!: string
	})

	#backup_datasource_parameters: close({
		// Whether to include cluster scope resources during backup.
		cluster_scoped_resources_enabled?: bool

		// The namespaces to be excluded during backup.
		excluded_namespaces?: [...string]

		// The resource types to be excluded during backup.
		excluded_resource_types?: [...string]

		// The namespaces to be included during backup.
		included_namespaces?: [...string]

		// The resource types to be included during backup.
		included_resource_types?: [...string]

		// The resources with such label selectors to be included during backup.
		label_selectors?: [...string]

		// Whether to take volume snapshots during backup.
		volume_snapshot_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
