package res

azurerm_kubernetes_fleet_member: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_fleet_member")
	close({
		timeouts?: #timeouts

		// The group this member belongs to for multi-cluster update management.
		group?: string
		id?:    string

		// The ARM resource ID of the cluster that joins the Fleet.
		kubernetes_cluster_id!: string

		// The Kubernetes Fleet ID within which this Kubernetes Fleet Member should exist.
		kubernetes_fleet_id!: string

		// The name of this Kubernetes Fleet Member.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
