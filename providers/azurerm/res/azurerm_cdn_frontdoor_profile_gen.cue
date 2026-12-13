package res

import "list"

azurerm_cdn_frontdoor_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_profile")
	close({
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		log_scrubbing_rule?: matchN(1, [#log_scrubbing_rule, list.MaxItems(3) & [...#log_scrubbing_rule]])
		timeouts?:           #timeouts
		id?:                 string

		// The name of the Front Door Profile.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The UUID of this Front Door Profile which will be sent in the HTTP Header as
		// the `X-Azure-FDID` attribute.
		resource_guid?: string

		// The maximum response timeout in seconds.
		response_timeout_seconds?: number

		// The SKU for this Front Door Profile.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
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

	#log_scrubbing_rule: close({
		// The variable to be scrubbed from the logs.
		match_variable!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
