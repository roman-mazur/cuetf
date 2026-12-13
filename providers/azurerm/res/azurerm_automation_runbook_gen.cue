package res

import "list"

azurerm_automation_runbook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_runbook")
	close({
		draft?:                matchN(1, [#draft, list.MaxItems(1) & [...#draft]])
		publish_content_link?: matchN(1, [#publish_content_link, list.MaxItems(1) & [...#publish_content_link]])
		timeouts?:             #timeouts

		// The name of the Automation Account in which the Runbook is created.
		automation_account_name!: string

		// The desired content of the runbook.
		content?: string

		// A description for the runbook.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string
		job_schedule?: [...close({
			job_schedule_id?: string
			parameters?: [string]: string
			run_on?:        string
			schedule_name?: string
		})]

		// The activity-level tracing options of the runbook, available only for
		// Graphical runbooks. Must turn on Verbose logging to see the tracing.
		log_activity_trace_level?: number

		// Progress log option.
		log_progress!: bool

		// Verbose log option.
		log_verbose!: bool

		// The name of the Runbook.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The type of the runbook.
		runbook_type!: string

		// The runtime environment name for the runbook.
		runtime_environment_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#draft: close({
		content_link?: matchN(1, [
			_#defs."/$defs/draft/$defs/content_link",
			list.MaxItems(1) & [..._#defs."/$defs/draft/$defs/content_link"],
		])
		parameters?:    matchN(1, [_#defs."/$defs/draft/$defs/parameters", [..._#defs."/$defs/draft/$defs/parameters"]])
		creation_time?: string

		// Whether the draft in edit mode.
		edit_mode_enabled?: bool

		// The output types of the runbook.
		output_types?:       [...string]
		last_modified_time?: string
	})

	#publish_content_link: close({
		hash?: matchN(1, [
			_#defs."/$defs/publish_content_link/$defs/hash",
			list.MaxItems(1) & [..._#defs."/$defs/publish_content_link/$defs/hash"],
		])

		// The URI of the runbook content.
		uri!: string

		// The version of the content.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/draft/$defs/content_link": close({
		hash?: matchN(1, [
			_#defs."/$defs/draft/$defs/content_link/$defs/hash",
			list.MaxItems(1) & [..._#defs."/$defs/draft/$defs/content_link/$defs/hash"],
		])

		// The URI of the runbook content.
		uri!: string

		// The version of the content.
		version?: string
	})

	_#defs: "/$defs/draft/$defs/content_link/$defs/hash": close({
		// The hash algorithm used to hash the content.
		algorithm!: string

		// The expected hash value of the content.
		value!: string
	})

	_#defs: "/$defs/draft/$defs/parameters": close({
		// The default value of the parameter.
		default_value?: string

		// The name of the parameter.
		key!: string

		// Whether this parameter is mandatory.
		mandatory?: bool

		// The position of the parameter.
		position?: number

		// The type of this parameter.
		type!: string
	})

	_#defs: "/$defs/publish_content_link/$defs/hash": close({
		// The hash algorithm used to hash the content.
		algorithm!: string

		// The expected hash value of the content.
		value!: string
	})
}
