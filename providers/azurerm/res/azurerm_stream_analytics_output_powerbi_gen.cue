package res

azurerm_stream_analytics_output_powerbi: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_powerbi")
	close({
		timeouts?: #timeouts

		// The name of the Power BI dataset.
		dataset!: string

		// The ID of the Power BI group, this must be a valid UUID.
		group_id!: string

		// The name of the Power BI group. Use this property to help remember which
		// specific Power BI group ID was used.
		group_name!: string
		id?:         string

		// The name of the Stream Output.
		name!: string

		// The ID of the Stream Analytics Job.
		stream_analytics_job_id!: string

		// The name of the Power BI table under the specified dataset.
		table!: string

		// The user display name of the user that was used to obtain the refresh token.
		token_user_display_name?: string

		// The user principal name (UPN) of the user that was used to obtain the refresh token.
		token_user_principal_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
