package res

azurerm_dev_center_project_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_project_pool")
	close({
		timeouts?: #timeouts

		// The name of the Dev Center Dev Box Definition.
		dev_box_definition_name!: string

		// The name of the Dev Center Attached Network in parent Project of the Dev Center Project Pool.
		dev_center_attached_network_name!: string

		// The ID of the Dev Center Project.
		dev_center_project_id!: string
		id?:                    string

		// Whether owners of Dev Boxes in the Dev Center Project Pool are added as local
		// administrators on the Dev Box.
		local_administrator_enabled!: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// A list of the regions of the managed Virtual Network. When specified, the Dev
		// Center Project Pool will use a Microsoft managed network.
		managed_virtual_network_regions?: [...string]

		// The name of this Dev Center Project Pool.
		name!: string

		// Whether Dev Boxes in the Pool will have SSO enabled or disabled.
		single_sign_on_enabled?: bool

		// The specified time in minutes to wait before stopping a Dev Center Dev Box
		// once disconnect is detected.
		stop_on_disconnect_grace_period_minutes?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
