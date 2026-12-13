package data

azurerm_virtual_desktop_host_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_desktop_host_pool")
	close({
		timeouts?: #timeouts

		// The custom RDP properties string for the Virtual Desktop Host Pool.
		custom_rdp_properties?: string

		// The description for the Virtual Desktop Host Pool.
		description?: string

		// The friendly name for the Virtual Desktop Host Pool.
		friendly_name?: string
		id?:            string

		// The type of load balancing performed by the Host Pool.
		load_balancer_type?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The maximum number of users that can have concurrent sessions on a session host.
		maximum_sessions_allowed?: number

		// The name of the Virtual Desktop Host Pool to retrieve.
		name!: string

		// The type of personal desktop assignment in use by the Host Pool.
		personal_desktop_assignment_type?: string

		// The preferred Application Group type for the Virtual Desktop Host Pool.
		preferred_app_group_type?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Returns `true` if the Start VM on Connection Feature is enabled.
		start_vm_on_connect?: bool
		scheduled_agent_updates?: [...close({
			enabled?: bool
			schedule?: [...close({
				day_of_week?: string
				hour_of_day?: number
			})]
			timezone?:                  string
			use_session_host_timezone?: bool
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The type of the Virtual Desktop Host Pool.
		type?: string

		// Returns `true` if the Host Pool is in Validation mode.
		validate_environment?: bool
	})

	#timeouts: close({read?: string})
}
