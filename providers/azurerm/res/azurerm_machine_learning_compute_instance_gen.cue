package res

import "list"

azurerm_machine_learning_compute_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_compute_instance")
	close({
		assign_to_user?:     matchN(1, [#assign_to_user, list.MaxItems(1) & [...#assign_to_user]])
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ssh?:                matchN(1, [#ssh, list.MaxItems(1) & [...#ssh]])
		timeouts?:           #timeouts
		authorization_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		description?:                   string
		id?:                            string
		local_auth_enabled?:            bool
		machine_learning_workspace_id!: string
		name!:                          string
		node_public_ip_enabled?:        bool
		subnet_resource_id?:            string
		virtual_machine_size!:          string
	})

	#assign_to_user: close({
		object_id?: string
		tenant_id?: string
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

	#ssh: close({
		port?:       number
		public_key!: string
		username?:   string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
