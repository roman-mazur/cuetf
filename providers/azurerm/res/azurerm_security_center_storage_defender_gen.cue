package res

azurerm_security_center_storage_defender: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_storage_defender")
	close({
		timeouts?: #timeouts
		id?:       string

		// The max GB to be scanned per Month. Omit this property or set to `-1` if no capping is needed.
		malware_scanning_on_upload_cap_gb_per_month?: number

		// Whether On Upload malware scanning should be enabled.
		malware_scanning_on_upload_enabled?: bool

		// Whether the settings defined for this Storage Account should override the
		// settings defined for the subscription.
		override_subscription_settings_enabled?: bool

		// The ID of the Event Grid Topic.
		scan_results_event_grid_topic_id?: string

		// Whether Sensitive Data Discovery should be enabled.
		sensitive_data_discovery_enabled?: bool

		// The ID of the Storage Account the defender applied to.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
