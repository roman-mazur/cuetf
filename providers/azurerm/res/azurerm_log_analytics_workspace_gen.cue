package res

import "list"

azurerm_log_analytics_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_workspace")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Whether the Log Analytics Workspace allows users accessing to data associated
		// with the resources they have permission to view, without permission to
		// workspace.
		allow_resource_only_permissions?: bool

		// Whether Customer Managed Storage is mandatory for query management.
		cmk_for_query_forced?: bool

		// The workspace daily quota for ingestion in GB.
		daily_quota_gb?: number

		// The ID of the Data Collection Rule to use for this workspace.
		data_collection_rule_id?: string
		id?:                      string

		// Whether to remove the data in the Log Analytics Workspace immediately after 30 days.
		immediate_data_purge_on_30_days_enabled?: bool

		// Controls public network access for ingestion into the Log Analytics Workspace.
		internet_ingestion_access_type?: string

		// Controls public network access for querying the Log Analytics Workspace.
		internet_query_access_type?: string

		// Whether the Log Analytics Workspace should allow local authentication methods
		// in addition to Microsoft Entra (Azure AD).
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Log Analytics Workspace. Workspace name should include 4-63
		// letters, digits or `-`. The `-` shouldn't be the first or the last symbol.
		name!: string

		// The Primary shared key for the Log Analytics Workspace.
		primary_shared_key?: string

		// The Capacity Reservation level in GB for this workspace.
		reservation_capacity_in_gb_per_day?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The workspace data retention in days.
		retention_in_days?: number

		// The Secondary shared key for the Log Analytics Workspace.
		secondary_shared_key?: string

		// The SKU of the Log Analytics Workspace.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Workspace (or Customer) ID for the Log Analytics Workspace.
		workspace_id?: string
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

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
