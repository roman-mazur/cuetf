package res

azurerm_application_insights_smart_detection_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_smart_detection_rule")
	close({
		timeouts?: #timeouts

		// A list of additional recipients that will be sent emails on this Application
		// Insights Smart Detection Rule.
		additional_email_recipients?: [...string]

		// The ID of the Application Insights component on which the Smart Detection Rule operates.
		application_insights_id!: string

		// Whether the Application Insights Smart Detection Rule is enabled.
		enabled?: bool
		id?:      string

		// The name of the Application Insights Smart Detection Rule.
		name!: string

		// Whether emails get sent to subscription owners.
		send_emails_to_subscription_owners?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
