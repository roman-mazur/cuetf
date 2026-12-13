package res

azurerm_sentinel_alert_rule_fusion: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_fusion")
	close({
		source?:   matchN(1, [#source, [...#source]])
		timeouts?: #timeouts

		// The GUID of the alert rule template which is used for this Sentinel Fusion Alert Rule.
		alert_rule_template_guid!: string

		// Whether this Sentinel Fusion Alert Rule should be enabled.
		enabled?: bool
		id?:      string

		// The ID of the Log Analytics Workspace this Sentinel Fusion Alert Rule belongs to.
		log_analytics_workspace_id!: string
	})

	#source: close({
		sub_type?: matchN(1, [_#defs."/$defs/source/$defs/sub_type", [..._#defs."/$defs/source/$defs/sub_type"]])

		// Whether this source signal is enabled or disabled in Fusion detection.
		enabled?: bool

		// The name of the Fusion source signal. Refer to Fusion alert rule template for supported values.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/source/$defs/sub_type": close({
		// Whether this source subtype under source signal is enabled or disabled in Fusion detection.
		enabled?: bool

		// The Name of the source subtype under a given source signal in Fusion
		// detection. Refer to Fusion alert rule template for supported values.
		name!: string

		// A list of severities that are enabled for this source subtype consumed in Fusion detection.
		severities_allowed!: [...string]
	})
}
