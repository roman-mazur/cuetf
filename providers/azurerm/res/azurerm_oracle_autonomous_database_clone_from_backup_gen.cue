package res

azurerm_oracle_autonomous_database_clone_from_backup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_autonomous_database_clone_from_backup")
	close({
		timeouts?: #timeouts

		// The password for the SYS, SYSTEM, and PDB Admin users. The password must be
		// at least 12 characters long, and contain at least 1 uppercase, 1 lowercase,
		// and 1 numeric character. It cannot contain the double quote symbol (`"`) or
		// the username `admin`, regardless of casing.
		admin_password!: string

		// The network access type for the Autonomous Database. If the property is
		// explicitly set to an empty list, it allows secure public access to the
		// database from any IP address. If specific ACL (Access Control List) values
		// are provided, access will be restricted to only the specified IP addresses.
		allowed_ip_addresses?: [...string]

		// Whether auto-scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled!: bool

		// Whether auto-scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled!: bool

		// Retention period, in days, for backups.
		backup_retention_period_in_days!: number

		// The autonomous database backup time stamp to be used for a cloning autonomous database.
		backup_timestamp?: string

		// The character set for the autonomous database.
		character_set!: string

		// The type of clone to create.
		clone_type!: string

		// The compute amount (CPUs) available to the database.
		compute_count!: number

		// The compute model of the Autonomous Database.
		compute_model!: string

		// A list of customer contact email addresses.
		customer_contacts?: [...string]

		// The maximum storage that can be allocated for the database, in terabytes.
		data_storage_size_in_tb!: number

		// A valid Oracle Database version for Autonomous Database.
		database_version!: string

		// The Autonomous Database workload type.
		database_workload!: string

		// The user-friendly name for the Autonomous Database.
		display_name!: string
		id?:           string

		// The Oracle license model that applies to the Oracle Autonomous Database.
		license_model!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required!: bool

		// The name which should be used for this autonomous database clone from backup.
		name!: string

		// The national character set for the autonomous database.
		national_character_set!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the source (primary) Autonomous Database.
		source_autonomous_database_id!: string

		// The ID of the subnet the resource is associated with.
		subnet_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Network this Autonomous Database Clone should be created in.
		virtual_network_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
