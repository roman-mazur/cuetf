package res

azurerm_kubernetes_cluster_deployment_safeguard: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_cluster_deployment_safeguard")
	close({
		timeouts?: #timeouts

		// A list of Kubernetes namespace names that should be excluded from Deployment
		// Safeguards enforcement. This allows certain namespaces to bypass the
		// configured policies.
		excluded_namespaces?: [...string]
		id?:                  string

		// The Kubernetes Cluster ID for which Deployment Safeguards should be configured.
		kubernetes_cluster_id!: string

		// The level of Deployment Safeguards enforcement.
		level!: string

		// The Pod Security Standards level to enforce.
		pod_security_standards_level?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
