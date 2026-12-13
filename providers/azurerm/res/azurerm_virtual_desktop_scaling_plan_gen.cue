package res

import "list"

azurerm_virtual_desktop_scaling_plan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_scaling_plan")
	close({
		host_pool?: matchN(1, [#host_pool, [...#host_pool]])
		schedule!:  matchN(1, [#schedule, list.MinItems(1) & [...#schedule]])
		timeouts?:  #timeouts

		// A description of the Scaling Plan.
		description?: string

		// The name of the tag associated with the VMs you want to exclude from autoscaling.
		exclusion_tag?: string

		// Friendly name of the Scaling Plan.
		friendly_name?: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Virtual Desktop Scaling Plan.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time Zone which should be used by the Scaling Plan for time based events,
		// [the possible values are defined
		// here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
		time_zone!: string
	})

	#host_pool: close({
		// The ID of the HostPool to assign the Scaling Plan to.
		hostpool_id!: string

		// Whether the scaling plan is enabled or disabled for the HostPool.
		scaling_plan_enabled!: bool
	})

	#schedule: close({
		// A list of days of the week on which this schedule will be used.
		days_of_week!: [...string]

		// The name of the schedule.
		name!: string

		// The load balancing algorithm to use during Off-Peak Hours.
		off_peak_load_balancing_algorithm!: string

		// The time at which Off-Peak scaling will begin. This is also the end-time for
		// the Ramp-Down period. The time must be specified in `HH:MM` format.
		off_peak_start_time!: string

		// The load balancing algorithm to use during Peak Hours.
		peak_load_balancing_algorithm!: string

		// The time at which Peak scaling will begin. This is also the end-time for the
		// Ramp-Up period. The time must be specified in `HH:MM` format.
		peak_start_time!: string

		// This is the value in percentage of used host pool capacity that will be
		// considered to evaluate whether to turn on/off Virtual Machines during the
		// ramp-down and off-peak hours. For example, if capacity threshold is
		// specified as 60% and your total host pool capacity is 100 sessions,
		// autoscale will turn on additional session hosts once the host pool exceeds a
		// load of 60 sessions.
		ramp_down_capacity_threshold_percent!: number

		// Whether users will be forced to log-off session hosts once the
		// `ramp_down_wait_time_minutes` value has been exceeded during the Ramp-Down
		// period.
		ramp_down_force_logoff_users!: bool

		// The load balancing algorithm to use during the Ramp-Down period.
		ramp_down_load_balancing_algorithm!: string

		// The minimum percentage of session host Virtual Machines that you would like
		// to get to for ramp-down and off-peak hours. For example, if Minimum
		// percentage of hosts is specified as 10% and total number of session hosts in
		// your host pool is 10, autoscale will ensure a minimum of 1 session host is
		// available to take user connections.
		ramp_down_minimum_hosts_percent!: number

		// The notification message to send to users during Ramp-Down period when they
		// are required to log-off.
		ramp_down_notification_message!: string

		// The time at which Ramp-Down scaling will begin. This is also the end-time for
		// the Ramp-Up period. The time must be specified in `HH:MM` format.
		ramp_down_start_time!: string

		// Controls Session Host shutdown behaviour during Ramp-Down period. Session
		// Hosts can either be shutdown when all sessions on the Session Host have
		// ended, or when there are no Active sessions left on the Session Host.
		ramp_down_stop_hosts_when!: string

		// The number of minutes during Ramp-Down period that autoscale will wait after
		// setting the session host VMs to drain mode, notifying any currently signed
		// in users to save their work before forcing the users to logoff. Once all
		// user sessions on the session host VM have been logged off, Autoscale will
		// shut down the VM.
		ramp_down_wait_time_minutes!: number

		// This is the value of percentage of used host pool capacity that will be
		// considered to evaluate whether to turn on/off Virtual Machines during the
		// ramp-up and peak hours. For example, if capacity threshold is specified as
		// `60%` and your total host pool capacity is `100` sessions, autoscale will
		// turn on additional session hosts once the host pool exceeds a load of `60`
		// sessions.
		ramp_up_capacity_threshold_percent?: number

		// The load balancing algorithm to use during the Ramp-Up period.
		ramp_up_load_balancing_algorithm!: string

		// The minimum percentage of session host Virtual Machines to start during
		// ramp-up for peak hours. For example, if Minimum percentage of hosts is
		// specified as `10%` and total number of session hosts in your host pool is
		// `10`, autoscale will ensure a minimum of `1` session host is available to
		// take user connections.
		ramp_up_minimum_hosts_percent?: number

		// The time at which Ramp-Up scaling will begin. This is also the end-time for
		// the Ramp-Up period. The time must be specified in `HH:MM` format.
		ramp_up_start_time!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
