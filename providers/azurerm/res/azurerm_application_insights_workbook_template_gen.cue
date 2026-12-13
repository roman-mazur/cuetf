package res

import "list"

azurerm_application_insights_workbook_template: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_workbook_template")
	close({
		galleries!: matchN(1, [#galleries, list.MinItems(1) & [...#galleries]])
		timeouts?:  #timeouts

		// Information about the author of the workbook template.
		author?: string
		id?:     string

		// Key value pairs of localized gallery. Each key is the locale code of
		// languages supported by the Azure portal.
		localized?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Application Insights Workbook Template.
		name!: string

		// Priority of the template. Determines which template to open when a workbook
		// gallery is opened in viewer mode.
		priority?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Valid JSON object containing workbook template payload.
		template_data!: string
	})

	#galleries: close({
		// Category for the gallery.
		category!: string

		// Name of the workbook template in the gallery.
		name!: string

		// Order of the template within the gallery.
		order?: number

		// Azure resource type supported by the gallery.
		resource_type?: string

		// Type of workbook supported by the workbook template.
		type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
