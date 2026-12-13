package res

azurerm_service_plan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_service_plan")
	close({
		timeouts?: #timeouts

		// The ID of the App Service Environment to create this Service Plan in.
		app_service_environment_id?: string
		id?:                         string

		// A string representing the Kind of Service Plan.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum number of workers to use in an Elastic SKU Plan or Premium Plan
		// that have `premium_plan_auto_scale_enabled` set to `true`. Cannot be set
		// unless using an Elastic or Premium SKU.
		maximum_elastic_worker_count?: number

		// The name which should be used for this Service Plan.
		name!: string

		// The O/S type for the App Services to be hosted in this plan.
		os_type!: string

		// Whether Per Site Scaling should be enabled.
		per_site_scaling_enabled?: bool

		// Whether automatic scaling should be enabled for the Premium SKU Plan. Cannot
		// be set unless using a Premium SKU.
		premium_plan_auto_scale_enabled?: bool

		// Whether this is a reserved Service Plan Type. `true` if `os_type` is `Linux`, otherwise `false`.
		reserved?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU for the plan.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The number of Workers (instances) to be allocated.
		worker_count?: number

		// Whether the Service Plan balances across Availability Zones in the region.
		zone_balancing_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
