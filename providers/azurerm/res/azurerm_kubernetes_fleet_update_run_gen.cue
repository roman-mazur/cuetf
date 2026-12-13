package res

import "list"

azurerm_kubernetes_fleet_update_run: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_fleet_update_run")
	close({
		managed_cluster_update!: matchN(1, [
			#managed_cluster_update,
			list.MaxItems(1) & list.MinItems(1) & [...#managed_cluster_update],
		])
		stage?:    matchN(1, [#stage, [...#stage]])
		timeouts?: #timeouts

		// The ID of the Fleet Update Strategy.
		fleet_update_strategy_id?: string
		id?:                       string

		// The ID of the Kubernetes Fleet Manager.
		kubernetes_fleet_manager_id!: string

		// The name which should be used for this Kubernetes Fleet Update Run.
		name!: string
	})

	#managed_cluster_update: close({
		node_image_selection?: matchN(1, [
			_#defs."/$defs/managed_cluster_update/$defs/node_image_selection",
			list.MaxItems(1) & [..._#defs."/$defs/managed_cluster_update/$defs/node_image_selection"],
		])
		upgrade!: matchN(1, [
			_#defs."/$defs/managed_cluster_update/$defs/upgrade",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/managed_cluster_update/$defs/upgrade"],
		])
	})

	#stage: close({
		group!: matchN(1, [_#defs."/$defs/stage/$defs/group", list.MinItems(1) & [..._#defs."/$defs/stage/$defs/group"]])

		// The time in seconds to wait at the end of this stage before starting the next one.
		after_stage_wait_in_seconds?: number

		// The name which should be used for this stage.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/managed_cluster_update/$defs/node_image_selection": close({
		// The node image upgrade type.
		type!: string
	})

	_#defs: "/$defs/managed_cluster_update/$defs/upgrade": close({
		// The Kubernetes version to upgrade the member clusters to.
		kubernetes_version?: string

		// The type of upgrade to perform.
		type!: string
	})

	_#defs: "/$defs/stage/$defs/group": close({
		// The name which should be used for this group.
		name!: string
	})
}
