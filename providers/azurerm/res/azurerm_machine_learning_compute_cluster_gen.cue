package res

import "list"

azurerm_machine_learning_compute_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_compute_cluster")
	close({
		identity?:       matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		scale_settings!: matchN(1, [#scale_settings, list.MaxItems(1) & list.MinItems(1) & [...#scale_settings]])
		ssh?:            matchN(1, [#ssh, list.MaxItems(1) & [...#ssh]])
		timeouts?:       #timeouts
		description?:    string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		local_auth_enabled?:            bool
		machine_learning_workspace_id!: string
		name!:                          string
		node_public_ip_enabled?:        bool
		ssh_public_access_enabled?:     bool
		subnet_resource_id?:            string
		vm_priority!:                   string
		vm_size!:                       string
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

	#scale_settings: close({
		max_node_count!:                       number
		min_node_count!:                       number
		scale_down_nodes_after_idle_duration!: string
	})

	#ssh: close({
		admin_password?: string
		admin_username!: string
		key_value?:      string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
