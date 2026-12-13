package res

import "list"

azurerm_kubernetes_cluster_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_cluster_extension")
	close({
		plan?:     matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		timeouts?: #timeouts
		aks_assigned_identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Cluster ID.
		cluster_id!: string

		// Configuration settings that are sensitive, as name-value pairs for configuring this extension.
		configuration_protected_settings?: [string]: string

		// Configuration settings, as name-value pairs for configuring this extension.
		configuration_settings?: [string]: string

		// The current version of the extension.
		current_version?: string

		// The type of extension. For more information, refer to [Available Extensions
		// for
		// AKS](https://learn.microsoft.com/azure/aks/cluster-extensions?tabs=azure-cli#currently-available-extensions).
		extension_type!: string

		// The name which should be used for this Kubernetes Cluster Extension.
		name!: string
		id?:   string

		// Namespace where the extension release must be placed for a cluster scoped
		// extension. If this namespace does not exist, it will be created.
		release_namespace?: string

		// The release train used by this extension.
		release_train?: string

		// Namespace where the extension will be created for a namespace scoped
		// extension. If this namespace does not exist, it will be created.
		target_namespace?: string

		// User-specified version that the extension should pin to. If it is not set,
		// Azure will use the latest version and auto upgrade it.
		version?: string
	})

	#plan: close({
		// The name of the plan from the marketplace.
		name!: string

		// The product of the plan from the marketplace.
		product!: string

		// The promotion code to use with the plan.
		promotion_code?: string

		// The publisher of the plan.
		publisher!: string

		// The version of the plan from the marketplace.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
