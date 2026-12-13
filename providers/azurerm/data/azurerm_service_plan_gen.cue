package data

azurerm_service_plan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_service_plan")
	close({
		timeouts?: #timeouts

		// The ID of the App Service Environment this Service Plan is part of.
		app_service_environment_id?: string
		id?:                         string

		// A string representing the Kind of Service Plan.
		kind?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The maximum number of workers in use in an Elastic SKU Plan.
		maximum_elastic_worker_count?: number

		// The name of this Service Plan.
		name!: string

		// The O/S type for the App Services hosted in this plan.
		os_type?: string

		// Whether per site scaling is enabled.
		per_site_scaling_enabled?: bool

		// Whether premium plan autoscale is enabled.
		premium_plan_auto_scale_enabled?: bool

		// Whether this is a reserved Service Plan Type. `true` if `os_type` is `Linux`, otherwise `false`.
		reserved?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU for the Service Plan.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The number of Workers (instances) allocated.
		worker_count?: number

		// Whether the Service Plan balances across Availability Zones in the region.
		zone_balancing_enabled?: bool
	})

	#timeouts: close({read?: string})
}
