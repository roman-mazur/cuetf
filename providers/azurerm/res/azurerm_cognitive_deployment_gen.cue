package res

import "list"

azurerm_cognitive_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_deployment")
	close({
		model!:    matchN(1, [#model, list.MaxItems(1) & list.MinItems(1) & [...#model]])
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// The ID of the Cognitive Services Account.
		cognitive_account_id!: string

		// Whether dynamic throttling is enabled.
		dynamic_throttling_enabled?: bool
		id?:                         string

		// The name of the Cognitive Services Account Deployment.
		name!: string

		// The name of RAI policy.
		rai_policy_name?: string

		// The name of the deployment that should serve requests when this deployment
		// would have otherwise been throttled due to reaching its throughput limit.
		spillover_deployment_name?: string

		// Deployment model version upgrade option.
		version_upgrade_option?: string
	})

	#model: close({
		// The format of the Cognitive Services Account Deployment model.
		format!: string

		// The name of the Cognitive Services Account Deployment model.
		name!: string

		// The version of Cognitive Services Account Deployment model. If `version` is
		// not specified, the default version of the model at the time will be
		// assigned.
		version?: string
	})

	#sku: close({
		// Tokens-per-Minute (TPM). The unit of measure for this field is in the
		// thousands of Tokens-per-Minute. If the resources SKU supports scale in/out
		// then the capacity field should be included in the resources' configuration.
		// If the scale in/out is not supported by the resources SKU then this field
		// can be safely omitted. For more information about TPM see the [product
		// documentation](https://learn.microsoft.com/azure/ai-services/openai/how-to/quota?tabs=rest).
		capacity?: number

		// If the service has different generations of hardware, for the same SKU, then
		// that can be captured here.
		family?: string

		// The name of the SKU.
		name!: string

		// The SKU size. When the name field is the combination of tier and some other
		// value, this would be the standalone code.
		size?: string

		// This property is required only when multiple tiers are available with the SKU name.
		tier?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
