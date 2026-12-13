package res

import "list"

azurerm_iot_security_solution: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iot_security_solution")
	close({
		additional_workspace?: matchN(1, [#additional_workspace, [...#additional_workspace]])
		recommendations?:      matchN(1, [#recommendations, list.MaxItems(1) & [...#recommendations]])
		timeouts?:             #timeouts

		// A list of disabled data sources for the Iot Security Solution.
		disabled_data_sources?: [...string]

		// The Display Name for this Iot Security Solution.
		display_name!: string

		// Whether the Iot Security Solution is enabled.
		enabled?: bool

		// A list of data which is to be exported to the analytic workspace.
		events_to_export?: [...string]
		id?:               string

		// The IoT Hub resource IDs to which this Iot Security Solution is applied.
		iothub_ids!: [...string]

		// The Azure Region in which to provision the resource.
		location!: string

		// The Log Analytics Workspace ID to which the security data will be sent.
		log_analytics_workspace_id?: string

		// Whether IP addresses should be unmasked in the log.
		log_unmasked_ips_enabled?: bool

		// The name of the Iot Security Solution.
		name!: string

		// An Azure Resource Graph query used to set the resources monitored.
		query_for_resources?: string

		// A list of subscription IDs on which the user defined resources query should be executed.
		query_subscription_ids?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#additional_workspace: close({
		// A list of data types which are sent to the workspace.
		data_types!: [...string]

		// The resource ID of the Log Analytics Workspace.
		workspace_id!: string
	})

	#recommendations: close({
		// Whether Principal Authentication is enabled for the ACR repository.
		acr_authentication?: bool

		// Whether the agent sends underutilized messages is enabled.
		agent_send_unutilized_msg?: bool

		// Whether to identify security related system configuration issues.
		baseline?: bool

		// Whether to optimize IoT Edge Hub memory.
		edge_hub_mem_optimize?: bool

		// Whether to configure logging for the IoT Edge module.
		edge_logging_option?: bool

		// Whether inconsistent module settings are enabled for SecurityGroup.
		inconsistent_module_settings?: bool

		// Whether to install the Azure IoT Security agent.
		install_agent?: bool

		// Whether to add the default IP filter policy that denies all.
		ip_filter_deny_all?: bool

		// Whether the IP filter rule's source allowable IP range is too large.
		ip_filter_permissive_rule?: bool

		// Whether any ports are open on the device.
		open_ports?: bool

		// Whether a Firewall Policy exists which allows necessary communication to/from the device.
		permissive_firewall_policy?: bool

		// Whether only necessary addresses or ports are allowed in.
		permissive_input_firewall_rules?: bool

		// Whether only necessary addresses or ports are allowed out.
		permissive_output_firewall_rules?: bool

		// Whether high level permissions are necessary for the module.
		privileged_docker_options?: bool

		// Whether any credentials are shared among devices.
		shared_credentials?: bool

		// Whether the TLS cypher suite needs to be updated.
		vulnerable_tls_cipher_suite?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
