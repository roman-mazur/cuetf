package res

import "list"

azurerm_virtual_desktop_host_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_host_pool")
	close({
		scheduled_agent_updates?: matchN(1, [#scheduled_agent_updates, list.MaxItems(1) & [...#scheduled_agent_updates]])
		timeouts?: #timeouts

		// A valid custom RDP properties string for the Virtual Desktop Host Pool,
		// available properties can be [found in this
		// article](https://learn.microsoft.com/windows-server/remote/remote-desktop-services/clients/rdp-files).
		custom_rdp_properties?: string

		// A description for the Virtual Desktop Host Pool.
		description?: string

		// A friendly name for the Virtual Desktop Host Pool.
		friendly_name?: string
		id?:            string

		// The type of the load balancer. Refer to the [Azure
		// documentation](https://learn.microsoft.com/azure/virtual-desktop/host-pool-load-balancing)
		// for more information.
		load_balancer_type!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// A valid integer value from 0 to 999999 for the maximum number of users that
		// have concurrent sessions on a session host. Should only be set if the `type`
		// of your Virtual Desktop Host Pool is `Pooled`.
		maximum_sessions_allowed?: number

		// The name of the Virtual Desktop Host Pool.
		name!: string

		// `Automatic` assignment - The service will select an available host and assign
		// it to a user. `Direct` assignment - Admin selects a specific host to assign
		// to a user.
		personal_desktop_assignment_type?: string

		// Option to specify the preferred Application Group type for the Virtual Desktop Host Pool.
		preferred_app_group_type?: string

		// Whether public network access is allowed for the Virtual Desktop Host Pool.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Enables or disables the Start VM on Connection Feature.
		start_vm_on_connect?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of the Virtual Desktop Host Pool.
		type!: string

		// Allows you to test service changes before they are deployed to production.
		validate_environment?: bool

		// A VM template for session hosts configuration within hostpool. This is a JSON string.
		vm_template?: string
	})

	#scheduled_agent_updates: close({
		schedule?: matchN(1, [
			_#defs."/$defs/scheduled_agent_updates/$defs/schedule",
			list.MaxItems(2) & [..._#defs."/$defs/scheduled_agent_updates/$defs/schedule"],
		])

		// Enables or disables scheduled updates of the AVD agent components (RDAgent,
		// Geneva Monitoring agent, and side-by-side stack) on session hosts. If this
		// is enabled then up to two `schedule` blocks must be defined.
		enabled?: bool

		// The time zone in which the agent update schedule will apply, [the possible
		// values are defined
		// here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
		// If `use_session_host_timezone` is enabled then it will override this
		// setting.
		timezone?: string

		// Whether scheduled agent updates should be applied based on the timezone of
		// the affected session host. If configured then this setting overrides
		// `timezone`.
		use_session_host_timezone?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/scheduled_agent_updates/$defs/schedule": close({
		// The day of the week on which agent updates should be performed.
		day_of_week!: string

		// The hour of day the update window should start. The update is a 2 hour period
		// following the hour provided. A leading zero should not be used.
		hour_of_day!: number
	})
}
