package data

azurerm_oracle_exadata_infrastructure: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_exadata_infrastructure")
	close({
		timeouts?: #timeouts

		// The requested number of additional storage servers activated for the Cloud
		// Exadata Infrastructure.
		activated_storage_count?: number

		// The requested number of additional storage servers for the Cloud Exadata Infrastructure.
		additional_storage_count?: number

		// The available storage can be allocated to the Cloud Exadata Infrastructure
		// resource, in gigabytes (GB).
		available_storage_size_in_gbs?: number

		// The number of compute servers for the Cloud Exadata Infrastructure.
		compute_count?: number

		// The compute model of the Exadata Infrastructure.
		compute_model?: string

		// The total number of CPU cores allocated.
		cpu_count?:         number
		customer_contacts?: [...string]

		// The data storage size in terabytes of the DATA disk group.
		data_storage_size_in_tbs?: number

		// The database server model type of the cloud Exadata infrastructure resource.
		database_server_type?: string

		// The local node storage allocated in GBs.
		db_node_storage_size_in_gbs?: number

		// The software version of the database servers (dom0) in the Cloud Exadata Infrastructure.
		db_server_version?: string

		// The user-friendly name for the Cloud Exadata Infrastructure resource. The
		// name does not need to be unique.
		display_name?: string
		defined_file_system_configuration?: [...close({
			backup_partition_enabled?: bool
			minimum_size_in_gb?:       number
			mount_point?:              string
			resizable_enabled?:        bool
		})]

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the last maintenance run.
		last_maintenance_run_id?: string

		// Additional information about the current lifecycle state.
		lifecycle_details?: string
		estimated_patching_time?: [...close({
			estimated_db_server_patching_time?:        number
			estimated_network_switches_patching_time?: number
			estimated_storage_server_patching_time?:   number
			total_estimated_patching_time?:            number
		})]

		// Cloud Exadata Infrastructure lifecycle state.
		lifecycle_state?: string
		id?:              string

		// The Azure Region in which the resource exists.
		location?: string

		// The total number of CPU cores available.
		max_cpu_count?: number

		// The total available DATA disk group size.
		max_data_storage_in_tbs?: number

		// The total local node storage available in GBs.
		max_db_node_storage_size_in_gbs?: number

		// The total memory available in GBs.
		max_memory_in_gbs?: number
		maintenance_window?: [...close({
			custom_action_timeout_enabled?: bool
			custom_action_timeout_in_mins?: number
			days_of_week?:                  [...string]
			hours_of_day?:                  [...number]
			lead_time_in_weeks?:            number
			monthly_patching_enabled?:      bool
			months?:                        [...string]
			patching_mode?:                 string
			preference?:                    string
			weeks_of_month?:                [...number]
		})]

		// The memory allocated in GBs.
		memory_size_in_gbs?: number

		// The monthly software version of the database servers (dom0) in the Cloud Exadata Infrastructure.
		monthly_db_server_version?: string

		// The monthly software version of the storage servers (cells) in the Cloud Exadata Infrastructure.
		monthly_storage_server_version?: string

		// The name of this Cloud Exadata Infrastructure.
		name!: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the next maintenance run.
		next_maintenance_run_id?: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the Cloud Exadata Infrastructure.
		ocid?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The model name of the Cloud Exadata Infrastructure resource.
		shape?: string

		// The number of storage servers for the Cloud Exadata Infrastructure.
		storage_count?: number

		// The storage server model type of the cloud Exadata infrastructure resource.
		storage_server_type?: string

		// The software version of the storage servers (cells) in the Cloud Exadata Infrastructure.
		storage_server_version?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The date and time the Cloud Exadata Infrastructure resource was created.
		time_created?: string

		// The total storage allocated to the Cloud Exadata Infrastructure resource, in gigabytes (GB).
		total_storage_size_in_gbs?: number

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
