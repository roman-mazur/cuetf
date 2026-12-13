package res

azurerm_sentinel_threat_intelligence_indicator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_threat_intelligence_indicator")
	close({
		external_reference?: matchN(1, [#external_reference, [...#external_reference]])
		granular_marking?:   matchN(1, [#granular_marking, [...#granular_marking]])
		kill_chain_phase?:   matchN(1, [#kill_chain_phase, [...#kill_chain_phase]])
		timeouts?:           #timeouts

		// Confidence levels of the Threat Intelligence Indicator.
		confidence?: number

		// The creator of the Threat Intelligence Indicator.
		created_by?: string

		// The date of this Threat Intelligence Indicator created.
		created_on?: string

		// Whether the Threat Intelligence entity is defanged.
		defanged?: bool

		// The description of the Threat Intelligence Indicator.
		description?: string

		// The display name of the Threat Intelligence Indicator.
		display_name!: string

		// The extension config of the Threat Intelligence Indicator in JSON format.
		extension?: string

		// The external ID of the Threat Intelligence Indicator.
		external_id?: string

		// The External last updated time in UTC.
		external_last_updated_time_utc?: string

		// The GUID of this Sentinel Threat Intelligence Indicator.
		guid?: string
		id?:   string

		// A list of indicator types of this Threat Intelligence Indicator.
		indicator_type?: [...string]

		// The language of the Threat Intelligence Indicator.
		language?: string

		// The last updated time of the Threat Intelligence Indicator in UTC.
		last_updated_time_utc?: string

		// A list of Threat Intelligence marking references.
		object_marking_refs?: [...string]

		// The pattern used by the Threat Intelligence Indicator. When `pattern_type`
		// set to `file`, `pattern` must be specified with `<HashName>:<Value>` format,
		// such as `MD5:78ecc5c05cd8b79af480df2f8fba0b9d`.
		pattern!: string
		parsed_pattern?: [...close({
			pattern_type_key?: string
			pattern_type_values?: [...close({
				value?:      string
				value_type?: string
			})]
		})]

		// The type of pattern used by the Threat Intelligence Indicator.
		pattern_type!: string

		// The version of a Threat Intelligence entity.
		pattern_version?: string

		// Whether the Threat Intelligence entity revoked.
		revoked?: bool

		// Source of the Threat Intelligence Indicator.
		source!: string

		// A list of tags of the Threat Intelligence Indicator.
		tags?: [...string]

		// A list of threat types of this Threat Intelligence Indicator.
		threat_types?: [...string]

		// The start of validate date in RFC3339.
		validate_from_utc!: string

		// The end of validate date of the Threat Intelligence Indicator in RFC3339 format.
		validate_until_utc?: string

		// The ID of the Log Analytics Workspace.
		workspace_id!: string
	})

	#external_reference: close({
		// The description of the external reference of the Threat Intelligence Indicator.
		description?: string

		// The list of hashes of the external reference of the Threat Intelligence Indicator.
		hashes?: [string]: string
		id?: string

		// The source name of the external reference of the Threat Intelligence Indicator.
		source_name?: string

		// The URL of the external reference of the Threat Intelligence Indicator.
		url?: string
	})

	#granular_marking: close({
		// The language of granular marking of the Threat Intelligence Indicator.
		language?: string

		// The reference of the granular marking of the Threat Intelligence Indicator.
		marking_ref?: string

		// A list of selectors of the granular marking of the Threat Intelligence Indicator.
		selectors?: [...string]
	})

	#kill_chain_phase: close({
		// The name which should be used for the Lockheed Martin cyber kill chain phase.
		name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
