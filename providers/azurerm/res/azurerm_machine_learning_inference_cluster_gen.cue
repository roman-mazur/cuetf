package res

import "list"

azurerm_machine_learning_inference_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_inference_cluster")
	close({
		identity?:        matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ssl?:             matchN(1, [#ssl, list.MaxItems(1) & [...#ssl]])
		timeouts?:        #timeouts
		cluster_purpose?: string

		// The Azure Region in which to provision the resource.
		location!:    string
		description?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		id?:                            string
		kubernetes_cluster_id!:         string
		machine_learning_workspace_id!: string
		name!:                          string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#ssl: close({
		cert?:                      string
		cname?:                     string
		key?:                       string
		leaf_domain_label?:         string
		overwrite_existing_domain?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
