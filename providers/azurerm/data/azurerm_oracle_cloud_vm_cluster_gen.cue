package data

azurerm_oracle_cloud_vm_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_cloud_vm_cluster")
	close({
		timeouts?: #timeouts

		// Client OCI backup subnet CIDR, default is `192.168.252.0/22`.
		backup_subnet_cidr?: string

		// The Cloud Exadata Infrastructure ID.
		cloud_exadata_infrastructure_id?: string

		// The cluster name for Cloud VM Cluster.
		cluster_name?: string

		// The OCID of the compartment.
		compartment_id?: string

		// The compute model of the Exadata Infrastructure.
		compute_model?: string
		compute_nodes?: [...string]

		// The number of CPU cores enabled on the Cloud VM Cluster.
		cpu_core_count?: number

		// The percentage assigned to DATA storage (user data and database files). The
		// remaining percentage is assigned to RECO storage (database redo logs,
		// archive logs, and recovery manager backups). See [Storage
		// Configuration](https://docs.oracle.com/en-us/iaas/exadatacloud/index.html#Exadata)
		// in the Exadata documentation for details on the impact of the configuration
		// settings on storage.
		data_storage_percentage?: number
		data_collection_options?: [...close({
			diagnostics_events_enabled?: bool
			health_monitoring_enabled?:  bool
			incident_logs_enabled?:      bool
		})]

		// The data disk group size to be allocated in TBs.
		data_storage_size_in_tbs?: number

		// The local node storage to be allocated in GBs.
		db_node_storage_size_in_gbs?: number

		// The type of redundancy configured for the Cloud VM Cluster. `NORMAL` is 2-way
		// redundancy. `HIGH` is 3-way redundancy.
		disk_redundancy?: string

		// The user-friendly name for the Cloud VM Cluster. The name does not need to be unique.
		display_name?: string
		db_servers?:   [...string]

		// The domain name for the Cloud VM Cluster.
		domain?: string

		// A valid Oracle Grid Infrastructure (GI) software version.
		gi_version?: string

		// The hostname for the Cloud VM Cluster without suffix.
		hostname?: string

		// The hostname for the Cloud VM Cluster with suffix.
		hostname_actual?: string
		file_system_configuration?: [...close({
			mount_point?: string
			size_in_gb?:  number
		})]

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the last maintenance update history entry. This value is updated when a
		// maintenance update starts.
		last_update_history_entry_id?: string

		// The Oracle license model that applies to the Cloud VM Cluster.
		license_model?: string

		// Additional information about the current lifecycle state.
		lifecycle_details?: string

		// Cloud VM Cluster lifecycle state enum.
		lifecycle_state?: string
		id?:              string

		// The port number configured for the listener on the Cloud VM Cluster.
		listener_port?: number
		iorm_config_cache?: [...close({
			db_plans?: [...close({
				db_name?:           string
				flash_cache_limit?: string
				share?:             number
			})]
			lifecycle_details?: string
			lifecycle_state?:   string
			objective?:         string
		})]

		// If true, database backup on local Exadata storage is configured for the Cloud
		// VM Cluster. If false, database backup on local Exadata storage is not
		// available in the Cloud VM Cluster.
		local_backup_enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string

		// The memory to be allocated in GBs.
		memory_size_in_gbs?: number

		// The name of this Cloud VM Cluster.
		name!: string

		// The number of nodes in the Cloud VM Cluster.
		node_count?: number

		// The list of
		// [OCIDs](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// for the Network Security Groups (NSGs) to which this resource belongs. For
		// more information about NSGs, see [Security
		// Rules](https://docs.oracle.com/en-us/iaas/Content/Network/Concepts/securityrules.htm).
		nsg_url?: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the Cloud VM Cluster.
		ocid?: string

		// The number of OCPU cores to enable on the Cloud VM Cluster. Only 1 decimal
		// place is allowed for the fractional part.
		ocpu_count?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The FQDN of the DNS record for the SCAN IP addresses that are associated with
		// the Cloud VM Cluster.
		scan_dns_name?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the DNS record for the SCAN IP addresses that are associated with the
		// Cloud VM Cluster.
		scan_dns_record_id?: string

		// The TCP Single Client Access Name (SCAN) port.
		scan_listener_port_tcp?: number

		// The TCPS Single Client Access Name (SCAN) port.
		scan_listener_port_tcp_ssl?: number

		// The model name of the Exadata hardware running the Cloud VM Cluster.
		shape?: string

		// If true, sparse disk group is configured for the Cloud VM Cluster. If false,
		// sparse disk group is not created.
		sparse_diskgroup_enabled?: bool

		// The public key portion of one or more key pairs used for SSH access to the Cloud VM Cluster.
		ssh_public_keys?: [...string]

		// The storage allocation for the disk group, in gigabytes (GB).
		storage_size_in_gbs?: number
		scan_ip_ids?:         [...string]

		// The ID of the Azure Resource Manager subnet resource.
		subnet_id?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the subnet associated with the Cloud VM Cluster.
		subnet_ocid?: string

		// Operating system version of the Exadata image.
		system_version?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The date and time that the Cloud VM Cluster was created.
		time_created?: string

		// The time zone of the Cloud VM Cluster. For details, see [Exadata
		// Infrastructure Time
		// Zones](https://docs.oracle.com/en-us/iaas/base-database/doc/manage-time-zone.html).
		time_zone?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the virtual IP (VIP) addresses associated with the Cloud VM Cluster. The
		// Cluster Ready Services (CRS) creates and maintains one VIP address for each
		// node in the Exadata Cloud Service instance to enable failover. If one node
		// fails, the VIP is reassigned to another active node in the Cluster.
		vip_ods?: [...string]

		// The ID to an Azure Resource Manager Virtual Network resource.
		virtual_network_id?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the zone the Cloud VM Cluster is associated with.
		zone_id?: string
	})

	#timeouts: close({read?: string})
}
