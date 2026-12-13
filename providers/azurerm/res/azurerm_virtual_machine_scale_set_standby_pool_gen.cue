package res

import "list"

azurerm_virtual_machine_scale_set_standby_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_scale_set_standby_pool")
	close({
		elasticity_profile!: matchN(1, [
			#elasticity_profile,
			list.MaxItems(1) & list.MinItems(1) & [...#elasticity_profile],
		])
		timeouts?: #timeouts

		// The fully qualified resource ID of a Virtual Machine Scale Set the pool is attached to.
		attached_virtual_machine_scale_set_id!: string
		id?:                                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Standby Pool.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The desired state of Virtual Machines in the pool.
		virtual_machine_state!: string
	})

	#elasticity_profile: close({
		// The maximum number of Virtual Machines in the standby pool.
		max_ready_capacity!: number

		// The desired minimum number of Virtual Machines in the standby pool.
		min_ready_capacity!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
