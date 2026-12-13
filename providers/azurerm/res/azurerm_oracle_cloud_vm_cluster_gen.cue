package res

import "list"

azurerm_oracle_cloud_vm_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_cloud_vm_cluster")
	close({
		data_collection_options?: matchN(1, [#data_collection_options, list.MaxItems(1) & [...#data_collection_options]])
		file_system_configuration?: matchN(1, [#file_system_configuration, [...#file_system_configuration]])
		timeouts?:                  #timeouts

		// The backup subnet CIDR of the Virtual Network associated with the Cloud VM Cluster.
		backup_subnet_cidr?: string

		// The
		// [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the Cloud Exadata infrastructure.
		cloud_exadata_infrastructure_id!: string

		// The cluster name for Cloud VM Cluster.
		cluster_name?: string

		// The number of CPU cores enabled on the Cloud VM Cluster.
		cpu_core_count!: number

		// The percentage assigned to DATA storage (user data and database files). The
		// remaining percentage is assigned to RECO storage (database redo logs,
		// archive logs, and recovery manager backups).
		data_storage_percentage?: number

		// The data disk group size to be allocated in TBs.
		data_storage_size_in_tbs?: number

		// The local node storage to be allocated in GBs.
		db_node_storage_size_in_gbs?: number

		// The list of DB servers.
		db_servers!: [...string]

		// The user-friendly name for the Cloud VM Cluster. The name does not need to be unique.
		display_name!: string

		// The name of the OCI Private DNS Zone to be associated with the Cloud VM Cluster.
		domain?: string

		// A valid Oracle Grid Infrastructure (GI) software version.
		gi_version!: string

		// The hostname for the Cloud VM Cluster without suffix.
		hostname!: string

		// The hostname for the Cloud VM Cluster with suffix.
		hostname_actual?: string
		id?:              string

		// The Oracle license model that applies to the Cloud VM Cluster, either
		// `BringYourOwnLicense` or `LicenseIncluded`.
		license_model!: string

		// If true, database backup on local Exadata storage is configured for the Cloud
		// VM Cluster. If `false`, database backup on local Exadata storage is not
		// available in the Cloud VM Cluster.
		local_backup_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The memory to be allocated in GBs.
		memory_size_in_gbs?: number

		// The name which should be used for this Cloud VM Cluster.
		name!: string

		// The
		// [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the Cloud VM Cluster.
		ocid?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The TCP Single Client Access Name (SCAN) port.
		scan_listener_port_tcp?: number

		// The TCPS Single Client Access Name (SCAN) port.
		scan_listener_port_tcp_ssl?: number

		// If true, the sparse disk group is configured for the Cloud VM Cluster. If
		// `false`, the sparse disk group is not created.
		sparse_diskgroup_enabled?: bool

		// The public key portion of one or more key pairs used for SSH access to the Cloud VM Cluster.
		ssh_public_keys!: [...string]

		// The ID of the subnet associated with the Cloud VM Cluster.
		subnet_id!: string

		// Operating system version of the Exadata image. System version must be <= Db
		// server major version (the first two parts of the DB server version e.g.
		// 23.1.X.X.XXXX). For Grid Infrastructure (GI) version 23.0.0.0 allowed system
		// versions are 23.1.19.0.0.241015, 23.1.20.0.0.241112, 23.1.22.0.0.250119,
		// 23.1.21.0.0.241204, 23.1.23.0.0.250207.
		system_version?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The time zone of the Cloud VM Cluster. For details, see [Exadata
		// Infrastructure Time
		// Zones](https://docs.cloud.oracle.com/iaas/Content/Database/References/timezones.htm).
		time_zone?: string

		// The ID of the Virtual Network associated with the Cloud VM Cluster.
		virtual_network_id!: string

		// The OCID of the OCI Private DNS Zone to be associated with the Cloud VM Cluster.
		zone_id?: string
	})

	#data_collection_options: close({
		// Whether diagnostic collection is enabled for the VM Cluster/Cloud VM
		// Cluster/VMBM DBCS. Enabling diagnostic collection allows you to receive
		// Events service notifications for guest VM issues. Diagnostic collection also
		// allows Oracle to provide enhanced service and proactive support for your
		// Exadata system. You can enable diagnostic collection during VM Cluster/Cloud
		// VM Cluster provisioning. You can also disable or enable it at any time using
		// the `UpdateVmCluster` or `updateCloudVmCluster` API.
		diagnostics_events_enabled?: bool

		// Whether health monitoring is enabled for the VM Cluster / Cloud VM Cluster /
		// VMBM DBCS. Enabling health monitoring allows Oracle to collect diagnostic
		// data and share it with its operations and support personnel. You may also
		// receive notifications for some events. Collecting health diagnostics enables
		// Oracle to provide proactive support and enhanced service for your system.
		// Optionally enable health monitoring while provisioning a system. You can
		// also disable or enable health monitoring anytime using the
		// `UpdateVmCluster`, `UpdateCloudVmCluster` or `updateDbsystem` API.
		health_monitoring_enabled?: bool

		// Whether incident logs and trace collection are enabled for the VM Cluster /
		// Cloud VM Cluster / VMBM DBCS. Enabling incident logs collection allows
		// Oracle to receive Events service notifications for guest VM issues, collect
		// incident logs and traces, and use them to diagnose issues and resolve them.
		// Optionally enable incident logs collection while provisioning a system. You
		// can also disable or enable incident logs collection anytime using the
		// `UpdateVmCluster`, `updateCloudVmCluster` or `updateDbsystem` API.
		incident_logs_enabled?: bool
	})

	#file_system_configuration: close({
		// The mount path of the file system.
		mount_point?: string

		// The size of the Virtual Machine's file system.
		size_in_gb?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
