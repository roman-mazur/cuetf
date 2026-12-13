package res

import "list"

azurerm_sentinel_metadata: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_metadata")
	close({
		author?:   matchN(1, [#author, list.MaxItems(1) & [...#author]])
		category?: matchN(1, [#category, list.MaxItems(1) & [...#category]])
		source?:   matchN(1, [#source, list.MaxItems(1) & [...#source]])
		support?:  matchN(1, [#support, list.MaxItems(1) & [...#support]])
		timeouts?: #timeouts

		// The ID of the content. Used to identify dependencies and content from solutions or community.
		content_id!: string

		// Schema version of the content. Can be used to distinguish between flows based
		// on the schema version.
		content_schema_version?: string

		// The Custom version of the content.
		custom_version?: string

		// Dependency for the content item, what other content items it requires to work.
		dependency?: string

		// The first publish date of solution content item.
		first_publish_date?: string

		// The ID of the icon, this ID can be fetched from the solution template.
		icon_id?: string
		id?:      string

		// The kind of content the metadata is for.
		kind!: string

		// The last publish date of solution content item.
		last_publish_date?: string

		// The name which should be used for this Sentinel Metadata.
		name!: string

		// The ID of the parent resource ID of the content item, which the metadata belongs to.
		parent_id!: string

		// A list of preview image file names. These will be taken from solution artifacts.
		preview_images?: [...string]

		// A list of preview image file names used for dark theme. These will be taken
		// from solution artifacts.
		preview_images_dark?: [...string]

		// A list of providers for the solution content item.
		providers?: [...string]

		// A list of tactics the resource covers.
		threat_analysis_tactics?: [...string]

		// A list of techniques the resource covers.
		threat_analysis_techniques?: [...string]

		// Version of the content.
		version?: string

		// The ID of the Log Analytics Workspace.
		workspace_id!: string
	})

	#author: close({
		// The email address of the author contact.
		email?: string

		// The link for author/vendor page.
		link?: string

		// The name of the author, company or person.
		name?: string
	})

	#category: close({
		// A list of domains for the solution content item.
		domains?: [...string]

		// A list of industry verticals for the solution content item.
		verticals?: [...string]
	})

	#source: close({
		// The ID of the content source, the solution ID, Log Analytics Workspace name etc.
		id?: string

		// The kind of the content source.
		kind!: string

		// The name of the content source, repo name, solution name, Log Analytics Workspace name, etc.
		name?: string
	})

	#support: close({
		// The email address of the support contact.
		email?: string

		// The link for support help.
		link?: string

		// The name of the support contact.
		name?: string

		// The type of support for content item.
		tier!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
