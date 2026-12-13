package res

import "list"

azurerm_dashboard_grafana: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dashboard_grafana")
	close({
		azure_monitor_workspace_integrations?: matchN(1, [
			#azure_monitor_workspace_integrations,
			[...#azure_monitor_workspace_integrations],
		])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		smtp?:     matchN(1, [#smtp, list.MaxItems(1) & [...#smtp]])
		timeouts?: #timeouts

		// Whether to enable the API key setting of the Grafana instance.
		api_key_enabled?: bool

		// Scope for DNS deterministic name hash calculation.
		auto_generated_domain_name_label_scope?: string

		// Whether to enable the Grafana instance to use deterministic outbound IPs.
		deterministic_outbound_ip_enabled?: bool

		// The endpoint of the Grafana instance.
		endpoint?: string

		// Which major version of Grafana to deploy.
		grafana_major_version!: string

		// The full Grafana software semantic version deployed.
		grafana_version?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Dashboard Grafana.
		name!: string

		// List of outbound IPs if deterministicOutboundIP is enabled.
		outbound_ip?: [...string]

		// Whether to enable traffic over the public interface.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the SKU used for the Grafana instance.
		sku?: string

		// The size of the SKU used for the Grafana instance.
		sku_size?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether to enable the zone redundancy setting of the Grafana instance.
		zone_redundancy_enabled?: bool
	})

	#azure_monitor_workspace_integrations: close({
		// The resource ID of the connected Azure Monitor Workspace.
		resource_id!: string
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

	#smtp: close({
		// Whether to enable the SMTP setting of the Grafana instance.
		enabled?: bool

		// Address used when sending emails.
		from_address!: string

		// Name used when sending emails.
		from_name?: string

		// SMTP server hostname with port, e.g. test.email.net:587.
		host!: string

		// Password of SMTP authentication.
		password!: string

		// Whether to use TLS when connecting to SMTP server.
		start_tls_policy!: string

		// User of SMTP authentication.
		user!: string

		// Whether to verify SSL for SMTP server.
		verification_skip_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
