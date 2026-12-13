package res

import "list"

azurerm_mssql_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_server")
	close({
		azuread_administrator?: matchN(1, [#azuread_administrator, list.MaxItems(1) & [...#azuread_administrator]])
		identity?:              matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:              #timeouts

		// The administrator login name for the new server. Required unless
		// `azuread_authentication_only` in the `azuread_administrator` block is
		// `true`. When omitted, Azure will generate a default username which cannot be
		// subsequently changed.
		administrator_login?: string

		// The password associated with the `administrator_login` user. Needs to comply
		// with Azure's [Password
		// Policy](https://msdn.microsoft.com/library/ms161959.aspx).
		administrator_login_password?: string

		// The Password associated with the `administrator_login` user. Needs to comply
		// with Azure's [Password
		// Policy](https://msdn.microsoft.com/library/ms161959.aspx).
		administrator_login_password_wo?: string

		// An integer value used to trigger an update for
		// `administrator_login_password_wo`. This property should be incremented when
		// updating `administrator_login_password_wo`.
		administrator_login_password_wo_version?: number

		// The connection policy the server will use.
		connection_policy?: string

		// Whether to enable the Express Vulnerability Assessment Configuration.
		express_vulnerability_assessment_enabled?: bool

		// The fully qualified domain name of the Azure SQL Server (e.g. myServerName.database.windows.net).
		fully_qualified_domain_name?: string
		id?:                          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Minimum TLS Version for all SQL Database and SQL Data Warehouse databases
		// associated with the server.
		minimum_tls_version?: string

		// The name of the Microsoft SQL Server. This needs to be globally unique within Azure.
		name!: string

		// Whether outbound network traffic is restricted for this server.
		outbound_network_restriction_enabled?: bool

		// The primary user Managed Identity ID.
		primary_user_assigned_identity_id?: string

		// Whether public network access is allowed for this server.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of dropped restorable database IDs on the server.
		restorable_dropped_database_ids?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The fully versioned `Key Vault` `Key` URL (e.g.
		// `'https://<YourVaultName>.vault.azure.net/keys/<YourKeyName>/<YourKeyVersion>`)
		// to be used as the `Customer Managed Key` (CMK/BYOK) for the `Transparent
		// Data Encryption` (TDE) layer.
		transparent_data_encryption_key_vault_key_id?: string

		// The version for the new server.
		version!: string
	})

	#azuread_administrator: close({
		// Whether only AD Users and administrators (e.g.
		// `azuread_administrator[0].login_username`) can be used to login, or also
		// local database users (e.g. `administrator_login`). When `true`, the
		// `administrator_login` and `administrator_login_password` properties can be
		// omitted.
		azuread_authentication_only?: bool

		// The login username of the Azure AD Administrator of this SQL Server.
		login_username!: string

		// The object ID of the Azure AD Administrator of this SQL Server.
		object_id!: string

		// The tenant ID of the Azure AD Administrator of this SQL Server.
		tenant_id?: string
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
