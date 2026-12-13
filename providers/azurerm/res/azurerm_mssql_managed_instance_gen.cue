package res

import "list"

azurerm_mssql_managed_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance")
	close({
		azure_active_directory_administrator?: matchN(1, [
			#azure_active_directory_administrator,
			list.MaxItems(1) & [...#azure_active_directory_administrator],
		])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The administrator login name for the new SQL Managed Instance.
		administrator_login?: string

		// The password associated with the `administrator_login` user. Needs to comply
		// with Azure's [Password
		// Policy](https://msdn.microsoft.com/library/ms161959.aspx).
		administrator_login_password?: string

		// How the SQL Managed Instance will be collated.
		collation?: string

		// The internal format of the SQL Managed Instance databases specific to the SQL engine version.
		database_format?: string

		// The DNS Zone where the SQL Managed Instance is located.
		dns_zone?: string

		// The ID of the SQL Managed Instance which will share the DNS zone. This is a
		// prerequisite for creating an
		// `azurerm_mssql_managed_instance_failover_group`. Setting this after creation
		// forces a new resource to be created.
		dns_zone_partner_id?: string

		// The fully qualified domain name of the Azure Managed SQL Instance.
		fqdn?: string

		// Whether the SQL Managed Instance should use the Next-gen General Purpose service tier.
		general_purpose_v2_enabled?: bool

		// The hybrid secondary usage for disaster recovery of the SQL Managed Instance.
		hybrid_secondary_usage?: string
		id?:                     string

		// What type of license the Managed Instance will use.
		license_type!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Public Maintenance Configuration window to apply to the SQL Managed Instance.
		maintenance_configuration_name?: string

		// The Minimum TLS Version.
		minimum_tls_version?: string

		// The name of the SQL Managed Instance. This needs to be globally unique within Azure.
		name!: string

		// How the SQL Managed Instance will be accessed.
		proxy_override?: string

		// Whether the public data endpoint is enabled.
		public_data_endpoint_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Service Principal type.
		service_principal_type?: string

		// The SKU Name for the SQL Managed Instance.
		sku_name!: string

		// The Storage Account type used to store backups for this database.
		storage_account_type?: string

		// The storage IOPS for the SQL Managed Instance. This can only be specified
		// when `general_purpose_v2_enabled` is `true`.
		storage_iops?: number

		// Maximum storage space for the SQL Managed instance. This should be a multiple of 32 (GB).
		storage_size_in_gb!: number

		// The subnet resource ID that the SQL Managed Instance will be associated with.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The TimeZone ID that the SQL Managed Instance will be operating in.
		timezone_id?: string

		// Number of cores that should be assigned to the SQL Managed Instance.
		vcores!: number

		// Whether the SQL Managed Instance is zone redundant.
		zone_redundant_enabled?: bool
	})

	#azure_active_directory_administrator: close({
		// Whether only Azure AD authentication can be used to log in to this SQL
		// Managed Instance. When `true`, the `administrator_login` and
		// `administrator_login_password` properties can be omitted.
		azuread_authentication_only_enabled?: bool

		// The login username of the Azure AD Administrator of this SQL Managed Instance.
		login_username!: string

		// The object ID of the Azure AD Administrator of this SQL Managed Instance.
		object_id!: string

		// The principal type of the Azure AD Administrator of this SQL Managed Instance.
		principal_type!: string

		// The tenant ID of the Azure AD Administrator of this SQL Managed Instance.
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
