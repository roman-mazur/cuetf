package res

import "list"

azurerm_arc_kubernetes_cluster_extension: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_kubernetes_cluster_extension")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The Cluster ID.
		cluster_id!: string

		// Configuration settings that are sensitive, as name-value pairs for configuring this extension.
		configuration_protected_settings?: [string]: string

		// Configuration settings, as name-value pairs for configuring this extension.
		configuration_settings?: [string]: string

		// The current version of the extension.
		current_version?: string

		// The type of extension. For more information, refer to [Available Extensions
		// for Arc-enabled Kubernetes
		// clusters](https://learn.microsoft.com/azure/azure-arc/kubernetes/extensions-release).
		extension_type!: string
		id?:             string

		// The name which should be used for this Arc Kubernetes Cluster Extension.
		name!: string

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

	#identity: close({
		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
