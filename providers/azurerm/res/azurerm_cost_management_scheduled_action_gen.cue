package res

azurerm_cost_management_scheduled_action: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cost_management_scheduled_action")
	close({
		timeouts?: #timeouts

		// UTC day on which cost analysis data will be emailed. This property is
		// applicable when `frequency` is `Monthly`.
		day_of_month?: number

		// A list of day names on which cost analysis data will be emailed. This
		// property is applicable when frequency is `Weekly` or `Monthly`.
		days_of_week?: [...string]

		// User visible input name of the Cost Management Scheduled Action.
		display_name!: string

		// Email address of the point of contact that should get the unsubscribe
		// requests of Scheduled Action notification emails.
		email_address_sender?: string

		// A list of email addresses that will receive the Scheduled Action.
		email_addresses!: [...string]

		// Subject of the email.
		email_subject!: string

		// The end date and time of the Scheduled Action (UTC).
		end_date!: string

		// Frequency of the schedule. Value `Monthly` requires either `weeks_of_month`
		// and `days_of_week` or `day_of_month` to be specified. Value `Weekly`
		// requires `days_of_week` to be specified.
		frequency!: string

		// UTC time at which cost analysis data will be emailed.
		hour_of_day?: number
		id?:          string

		// Message to be added in the email.
		message?: string

		// The name which should be used for this Azure Cost Management Scheduled Action.
		name!: string

		// The start date and time of the Scheduled Action (UTC).
		start_date!: string

		// The ID of the Cost Management View that is used by the Scheduled Action.
		view_id!: string

		// A list of weeks in which cost analysis data will be emailed. This property is
		// applicable when `frequency` is `Monthly` and used in combination with
		// `days_of_week`.
		weeks_of_month?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
