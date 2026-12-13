package data

import "list"

azurerm_dashboard_grafana: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dashboard_grafana")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Whether the API key setting of the Grafana instance is enabled.
		api_key_enabled?: bool

		// Scope for DNS deterministic name hash calculation.
		auto_generated_domain_name_label_scope?: string

		// Integrations for Azure Monitor Workspace.
		azure_monitor_workspace_integrations?: [...close({resource_id?: string})]

		// Whether the Grafana instance uses deterministic outbound IPs.
		deterministic_outbound_ip_enabled?: bool

		// The endpoint of the Grafana instance.
		endpoint?: string

		// Major version of Grafana instance.
		grafana_major_version?: string

		// The full Grafana software semantic version deployed.
		grafana_version?: string
		id?:              string

		// The Azure Region in which the resource exists.
		location?: string

		// Name of the grafana dashboard.
		name!: string

		// Whether public endpoint access is allowed for this server.
		public_network_access_enabled?: bool
		outbound_ips?:                  [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The name of the SKU used for the Grafana instance.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The zone redundancy setting of the Grafana instance.
		zone_redundancy_enabled?: bool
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

	#timeouts: close({read?: string})
}
