package res

import "list"

azurerm_automation_source_control: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_source_control")
	close({
		security!: matchN(1, [#security, list.MaxItems(1) & list.MinItems(1) & [...#security]])
		timeouts?: #timeouts

		// Whether to automatically sync the Source Control.
		automatic_sync?: bool

		// The ID of Automation Account to manage this Source Control.
		automation_account_id!: string

		// The repo branch of the Source Control. Empty value is valid only for `VsoTfvc`.
		branch?: string

		// A short description of the Source Control.
		description?: string

		// The folder path of the source control. This Path must be relative.
		folder_path!: string
		id?:          string

		// The name which should be used for this Automation Source Control.
		name!: string

		// Whether auto publish the Source Control.
		publish_runbook_enabled?: bool

		// The Repository URL of the source control.
		repository_url!: string

		// The source type of Source Control.
		source_control_type!: string
	})

	#security: close({
		// The refresh token of specified repository.
		refresh_token?: string

		// The access token of specified repo.
		token!: string

		// The token type.
		token_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
