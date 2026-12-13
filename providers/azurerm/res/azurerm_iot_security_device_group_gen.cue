package res

import "list"

azurerm_iot_security_device_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iot_security_device_group")
	close({
		allow_rule?: matchN(1, [#allow_rule, list.MaxItems(1) & [...#allow_rule]])
		range_rule?: matchN(1, [#range_rule, [...#range_rule]])
		timeouts?:   #timeouts
		id?:         string

		// The ID of the IoT Hub which to link the Security Device Group to.
		iothub_id!: string

		// The name of the Device Security Group.
		name!: string
	})

	#allow_rule: close({
		// Which IP is not allowed to be connected to in current device group for inbound connection.
		connection_from_ips_not_allowed?: [...string]

		// Which IP is not allowed to be connected to in current device group for outbound connection.
		connection_to_ips_not_allowed?: [...string]

		// Which local user is not allowed to login in current device group.
		local_users_not_allowed?: [...string]

		// Which process is not allowed to be executed in current device group.
		processes_not_allowed?: [...string]
	})

	#range_rule: close({
		// The time range. Represented in ISO 8601 duration format.
		duration!: string

		// The maximum threshold in the given time window.
		max!: number

		// The minimum threshold in the given time window.
		min!: number

		// The type of supported rule type.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
