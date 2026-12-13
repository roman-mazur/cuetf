package res

azurerm_cost_anomaly_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cost_anomaly_alert")
	close({
		timeouts?: #timeouts

		// The display name which should be used for this Cost Anomaly Alert.
		display_name!: string

		// A list of email addresses which the Anomaly Alerts are sent to.
		email_addresses!: [...string]

		// The email subject of the Cost Anomaly Alerts. Maximum length of the subject is 50.
		email_subject!: string
		id?:            string

		// The message of the Cost Anomaly Alert. Maximum length of the message is 100.
		message?: string

		// The name which should be used for this Cost Anomaly Alert. The name can
		// contain only lowercase letters, numbers and hyphens.
		name!: string

		// The email address of the point of contact that should get the unsubscribe
		// requests and notification emails.
		notification_email?: string

		// The ID of the Subscription this Cost Anomaly Alert is scoped to.
		subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
