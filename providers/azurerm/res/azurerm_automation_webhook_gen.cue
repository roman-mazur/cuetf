package res

azurerm_automation_webhook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_webhook")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Webhook is created.
		automation_account_name!: string

		// Controls if Webhook is enabled.
		enabled?: bool

		// Timestamp when the webhook expires.
		expiry_time!: string
		id?:          string

		// The name of the Webhook.
		name!: string

		// Map of input parameters passed to runbook.
		parameters?: [string]: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Name of the hybrid worker group the Webhook job will run on.
		run_on_worker_group?: string

		// Name of the Automation Runbook to execute by Webhook.
		runbook_name!: string

		// URI to initiate the webhook. Can be generated using [Generate URI
		// API](https://learn.microsoft.com/rest/api/automation/webhook/generate-uri).
		// By default, new URI is generated on each new resource creation.
		uri?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
