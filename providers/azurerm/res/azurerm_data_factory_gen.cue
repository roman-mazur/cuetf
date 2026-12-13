package res

import "list"

azurerm_data_factory: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory")
	close({
		github_configuration?: matchN(1, [#github_configuration, list.MaxItems(1) & [...#github_configuration]])
		global_parameter?:     matchN(1, [#global_parameter, [...#global_parameter]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:             #timeouts
		vsts_configuration?:   matchN(1, [#vsts_configuration, list.MaxItems(1) & [...#vsts_configuration]])

		// The Azure Key Vault Key ID to be used as the Customer Managed Key (CMK) for double encryption.
		customer_managed_key_id?: string

		// The ID of the User Assigned Identity associated with the Customer Managed
		// Key. Can be left empty once factory is created to use the System Assigned
		// Identity. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/enable-customer-managed-key)
		// for more information.
		customer_managed_key_identity_id?: string
		id?:                               string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether Managed Virtual Network is enabled.
		managed_virtual_network_enabled?: bool

		// The name of the Data Factory. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// Whether the Data Factory is visible to the public network.
		public_network_enabled?: bool

		// The ID of the Purview Account resource associated with the Data Factory.
		purview_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#github_configuration: close({
		// The GitHub account name.
		account_name!: string

		// The branch of the repository to get code from.
		branch_name!: string

		// The GitHub Enterprise host name. For example:
		// `https://github.<mydomain>.com`. Use `https://github.com` for open source
		// repositories.
		git_url?:        string
		last_commit_id?: string

		// Whether automated publishing is enabled.
		publishing_enabled?: bool

		// The name of the git repository.
		repository_name!: string

		// The root folder within the repository. Set to `/` for the top level.
		root_folder!: string
	})

	#global_parameter: close({
		// The global parameter name.
		name!: string

		// The global parameter type.
		type!: string

		// The global parameter value.
		value!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#vsts_configuration: close({
		// The VSTS account name.
		account_name!: string

		// The branch of the repository to get code from.
		branch_name!: string

		// The name of the VSTS project.
		project_name!: string

		// Whether automated publishing is enabled.
		publishing_enabled?: bool

		// The name of the git repository.
		repository_name!: string

		// The root folder within the repository. Set to `/` for the top level.
		root_folder!: string

		// The Tenant ID associated with the VSTS account.
		tenant_id!: string
	})
}
