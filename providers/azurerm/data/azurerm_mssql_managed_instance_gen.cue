package data

azurerm_mssql_managed_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_managed_instance")
	close({
		timeouts?: #timeouts

		// The administrator login name for the SQL Managed Instance.
		administrator_login?: string

		// How the SQL Managed Instance will be collated.
		collation?:               string
		customer_managed_key_id?: string

		// The DNS Zone where the SQL Managed Instance is located.
		dns_zone?: string

		// The ID of the SQL Managed Instance which shares the DNS zone.
		dns_zone_partner_id?: string

		// The fully qualified domain name of the Azure Managed SQL Instance.
		fqdn?: string

		// Whether the SQL Managed Instance is using the Next-gen General Purpose service tier.
		general_purpose_v2_enabled?: bool

		// What type of license the SQL Managed Instance uses.
		license_type?: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Minimum TLS Version.
		minimum_tls_version?: string

		// The name of the SQL Managed Instance.
		name!: string

		// How the SQL Managed Instance will be accessed.
		proxy_override?: string

		// Whether the public data endpoint is enabled.
		public_data_endpoint_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU Name of the SQL Managed Instance.
		sku_name?: string

		// The Storage Account type used to store backups for this database.
		storage_account_type?: string

		// Maximum storage space allocated for the SQL Managed Instance.
		storage_size_in_gb?: number

		// The subnet resource ID that the SQL Managed Instance is associated with.
		subnet_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The TimeZone ID that the SQL Managed Instance is running in.
		timezone_id?: string

		// Number of cores that are assigned to the SQL Managed Instance.
		vcores?: number
	})

	#timeouts: close({read?: string})
}
