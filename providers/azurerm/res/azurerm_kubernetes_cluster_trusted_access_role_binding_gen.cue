package res

azurerm_kubernetes_cluster_trusted_access_role_binding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_cluster_trusted_access_role_binding")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Kubernetes Cluster ID within which this Kubernetes Cluster Trusted Access
		// Role Binding should exist.
		kubernetes_cluster_id!: string

		// The name of this Kubernetes Cluster Trusted Access Role Binding.
		name!: string

		// A list of roles to bind, each item is a resource type qualified role name.
		roles!: [...string]

		// The ARM resource ID of source resource that trusted access is configured for.
		source_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
