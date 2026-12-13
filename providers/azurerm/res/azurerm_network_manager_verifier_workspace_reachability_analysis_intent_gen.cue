package res

import "list"

azurerm_network_manager_verifier_workspace_reachability_analysis_intent: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_verifier_workspace_reachability_analysis_intent")
	close({
		ip_traffic!: matchN(1, [#ip_traffic, list.MaxItems(1) & list.MinItems(1) & [...#ip_traffic]])
		timeouts?:   #timeouts

		// The description of the resource.
		description?: string

		// The ID of the destination resource.
		destination_resource_id!: string
		id?:                      string

		// The name which should be used for this Network Manager Verifier Workspace
		// Reachability Analysis Intent.
		name!: string

		// The ID of the source resource.
		source_resource_id!: string

		// The ID of the Network Manager Verifier Workspace.
		verifier_workspace_id!: string
	})

	#ip_traffic: close({
		// A list of IPv4 or IPv6 addresses or ranges using CIDR notation of the source you want to verify.
		destination_ips!: [...string]

		// A list of ports or ranges of the destination you want to verify. To specify
		// any port, use `["*"]`.
		destination_ports!: [...string]

		// A list of network protocols.
		protocols!: [...string]

		// A list of IPv4 or IPv6 addresses or ranges using CIDR notation of the source you want to verify.
		source_ips!: [...string]

		// A list of ports or ranges of the source you want to verify. To specify any port, use `["*"]`.
		source_ports!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
