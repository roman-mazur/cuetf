package res

azurerm_iotcentral_application_network_rule_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iotcentral_application_network_rule_set")
	close({
		ip_rule?:  matchN(1, [#ip_rule, [...#ip_rule]])
		timeouts?: #timeouts

		// Whether these IP Rules apply for device connectivity to IoT Hub and Device
		// Provisioning Service associated with this IoT Central Application.
		apply_to_device?: bool

		// The default action for the IoT Central Application Network Rule Set.
		default_action?: string
		id?:             string

		// The ID of the IoT Central Application.
		iotcentral_application_id!: string
	})

	#ip_rule: close({
		// The IP address range in CIDR notation for the IP Rule.
		ip_mask!: string

		// The name of the IP Rule.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
