package res

import "list"

azurerm_synapse_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_workspace")
	close({
		azure_devops_repo?:    matchN(1, [#azure_devops_repo, list.MaxItems(1) & [...#azure_devops_repo]])
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		github_repo?:          matchN(1, [#github_repo, list.MaxItems(1) & [...#github_repo]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:             #timeouts

		// Whether to allow only Entra ID authentication to resources within this Synapse Workspace.
		azuread_authentication_only?: bool

		// Subnet ID used for computes in workspace.
		compute_subnet_id?: string

		// A map of Connectivity endpoints for this Synapse Workspace.
		connectivity_endpoints?: [string]: string

		// Whether data exfiltration protection is enabled in this workspace. If set to
		// `true`, `managed_virtual_network_enabled` must also be set to `true`.
		data_exfiltration_protection_enabled?: bool
		id?:                                   string

		// Allowed AAD Tenant IDs For Linking.
		linking_allowed_for_aad_tenant_ids?: [...string]

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		managed_resource_group_name?: string

		// Whether Virtual Network is enabled for all computes in this workspace.
		managed_virtual_network_enabled?: bool

		// The name which should be used for this Synapse Workspace.
		name!: string

		// Whether public network access is allowed for the Cognitive Account.
		public_network_access_enabled?: bool

		// The ID of Purview Account.
		purview_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The login name of the SQL administrator. If this is not provided
		// `customer_managed_key` must be provided.
		sql_administrator_login?: string

		// The Password associated with the `sql_administrator_login` for the SQL
		// administrator. If this is not provided `customer_managed_key` must be
		// provided.
		sql_administrator_login_password?: string

		// Whether pipelines (running as workspace's System Assigned Identity) are
		// allowed to access SQL pools.
		sql_identity_control_enabled?: bool

		// The ID of storage Data Lake gen2 filesystem resource.
		storage_data_lake_gen2_filesystem_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#azure_devops_repo: close({
		// The Azure DevOps account name.
		account_name!: string

		// The collaboration branch of the repository to get code from.
		branch_name!: string

		// The last commit ID.
		last_commit_id?: string

		// The name of the Azure DevOps project.
		project_name!: string

		// The name of the git repository.
		repository_name!: string

		// The root folder within the repository. Set to `/` for the top level.
		root_folder!: string

		// The ID of the tenant for the Azure DevOps account.
		tenant_id?: string
	})

	#customer_managed_key: close({
		// An identifier for the key. Name needs to match the name of the key used with
		// the `azurerm_synapse_workspace_key` resource.
		key_name?: string

		// The Azure Key Vault Key Versionless ID to be used as the Customer Managed Key
		// (CMK) for double encryption (e.g.
		// `https://example-keyvault.vault.azure.net/type/cmk/`).
		key_versionless_id!: string

		// The User Assigned Identity ID to be used for accessing the Customer Managed Key for encryption.
		user_assigned_identity_id?: string
	})

	#github_repo: close({
		// The GitHub account name.
		account_name!: string

		// The collaboration branch of the repository to get code from.
		branch_name!: string

		// The GitHub Enterprise host name. For example: `https://github.<mydomain>.com`.
		git_url?: string

		// The last commit ID.
		last_commit_id?: string

		// The name of the git repository.
		repository_name!: string

		// The root folder within the repository. Set to `/` for the top level.
		root_folder!: string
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
}
