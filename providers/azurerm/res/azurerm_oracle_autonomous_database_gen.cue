package res

import "list"

azurerm_oracle_autonomous_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_autonomous_database")
	close({
		long_term_backup_schedule?: matchN(1, [
			#long_term_backup_schedule,
			list.MaxItems(1) & [...#long_term_backup_schedule],
		])
		timeouts?: #timeouts

		// The password must be between `12` and `30` characters long, and must contain
		// at least 1 uppercase, 1 lowercase, and 1 numeric character. It cannot
		// contain the double quote symbol (`"`) or the username `admin`, regardless of
		// casing.
		admin_password!: string

		// The network access type for the Autonomous Database. If the property is
		// explicitly set to an empty list, it allows secure public access to the
		// database from any IP address. If specific ACL (Access Control List) values
		// are provided, access will be restricted to only the specified IP addresses.
		allowed_ips?: [...string]

		// Whether auto scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled!: bool

		// Whether auto scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled!: bool

		// Retention period, in days, for backups.
		backup_retention_period_in_days!: number

		// The character set for the autonomous database.
		character_set!: string

		// The compute amount (CPUs) available to the database. Minimum and maximum
		// values depend on the compute model and whether the database is an Autonomous
		// Database Serverless instance or an Autonomous Database on Dedicated Exadata
		// Infrastructure. For an Autonomous Database Serverless instance, the `ECPU`
		// compute model requires a minimum value of one, for databases in the elastic
		// resource pool and minimum value of two, otherwise. When using `cpuCoreCount`
		// parameter, it is an error to specify computeCount to a non-null value.
		// Providing `computeModel` and `computeCount` is the preferred method for both
		// OCPU and ECPU.
		compute_count!: number

		// The compute model of the Autonomous Database. If using `cpuCoreCount` then it
		// is an error to specify `computeModel` to a non-null value. ECPU compute
		// model is the recommended model and OCPU compute model is legacy.
		compute_model!: string

		// A list of customer contacts as email addresses.
		customer_contacts?: [...string]

		// The maximum storage that can be allocated for the database, in terabytes.
		data_storage_size_in_tbs!: number

		// A valid Oracle Database version for Autonomous Database.
		db_version!: string

		// The Autonomous Database workload type.
		db_workload!: string

		// The user-friendly name for the Autonomous Database. The name does not have to be unique.
		display_name!: string
		id?:           string

		// The Oracle license model that applies to the Oracle Autonomous Database.
		// Bring your own license (BYOL) allows you to apply your current on-premises
		// Oracle software licenses to equivalent, highly automated Oracle services in
		// the cloud. License Included allows you to subscribe to new Oracle Database
		// software licenses and the Oracle Database service. When provisioning an
		// [Autonomous Database on dedicated Exadata
		// infrastructure](https://docs.oracle.com/en/cloud/paas/autonomous-database/index.html),
		// this attribute must be null. It is already set at the Autonomous Exadata
		// Infrastructure level. When provisioning an [Autonomous Database
		// Serverless](https://docs.oracle.com/en/cloud/paas/autonomous-database/index.html)
		// database, if a value is not specified, the system defaults the value to
		// `BRING_YOUR_OWN_LICENSE`. Bring your own license (BYOL) also allows you to
		// select the DB edition using the optional parameter.
		license_model!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maintenance patch level for the Autonomous Database.
		maintenance_patch_level?: string

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required!: bool

		// The name which should be used for this Autonomous Database.
		name!: string

		// The national character set for the autonomous database.
		national_character_set!: string

		// The
		// [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the Autonomous Database.
		ocid?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The
		// [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the subnet the resource is associated with.
		subnet_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the VNet associated with the cloud VM cluster.
		virtual_network_id?: string
	})

	#long_term_backup_schedule: close({
		// A boolean value that indicates whether the long term backup schedule is enabled.
		enabled!: bool

		// The schedule for automated long-term backups. For example, if the Backup date
		// and Time is `Jan 24, 2025 00:09:00 UTC` and this is a Tuesday, and Weekly is
		// selected, the long-term backup will happen every Tuesday.
		repeat_cadence!: string

		// The retention period in days for the Autonomous Database Backup.
		retention_period_in_days!: number

		// The date and time in which the backup should be taken in ISO8601 Date Time format.
		time_of_backup!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
