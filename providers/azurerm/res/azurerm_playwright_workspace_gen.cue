package res

azurerm_playwright_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_playwright_workspace")
	close({
		timeouts?: #timeouts

		// The data plane service API URI of the Playwright Workspace. The format of URI
		// is
		// `https://{location}.api.playwright.microsoft.com/playwrightworkspaces/{uuid}`.
		// To use the Playwright Workspace remote browsers, apply the URI according to
		// the
		// [documentation](https://learn.microsoft.com/azure/app-testing/playwright-workspaces/quickstart-run-end-to-end-tests?tabs=playwrightcli&pivots=playwright-test-runner#configure-the-browser-endpoint).
		dataplane_uri?: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Playwright Workspace.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID in GUID format of the Playwright Workspace.
		uuid?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
