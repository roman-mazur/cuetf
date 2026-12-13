package res

import "list"

azurerm_service_fabric_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_service_fabric_cluster")
	close({
		azure_active_directory?: matchN(1, [#azure_active_directory, list.MaxItems(1) & [...#azure_active_directory]])
		certificate?:            matchN(1, [#certificate, list.MaxItems(1) & [...#certificate]])
		certificate_common_names?: matchN(1, [
			#certificate_common_names,
			list.MaxItems(1) & [...#certificate_common_names],
		])
		client_certificate_common_name?: matchN(1, [
			#client_certificate_common_name,
			[...#client_certificate_common_name],
		])
		client_certificate_thumbprint?: matchN(1, [#client_certificate_thumbprint, [...#client_certificate_thumbprint]])
		diagnostics_config?:            matchN(1, [#diagnostics_config, list.MaxItems(1) & [...#diagnostics_config]])
		fabric_settings?:               matchN(1, [#fabric_settings, [...#fabric_settings]])
		node_type!:                     matchN(1, [#node_type, list.MinItems(1) & [...#node_type]])
		reverse_proxy_certificate?: matchN(1, [
			#reverse_proxy_certificate,
			list.MaxItems(1) & [...#reverse_proxy_certificate],
		])
		reverse_proxy_certificate_common_names?: matchN(1, [
			#reverse_proxy_certificate_common_names,
			list.MaxItems(1) & [...#reverse_proxy_certificate_common_names],
		])
		timeouts?:       #timeouts
		upgrade_policy?: matchN(1, [#upgrade_policy, list.MaxItems(1) & [...#upgrade_policy]])

		// A list of one or more features which should be enabled, such as `DnsService`.
		add_on_features?:      [...string]
		cluster_code_version?: string

		// The Cluster Endpoint for this Service Fabric Cluster.
		cluster_endpoint?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The Management Endpoint of the cluster such as `http://example.com`.
		management_endpoint!: string

		// The name of the Service Fabric Cluster.
		name!: string

		// The Reliability Level of the Cluster.
		reliability_level!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The logical grouping of VMs in upgrade domains.
		service_fabric_zonal_upgrade_mode?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Upgrade Mode of the cluster.
		upgrade_mode!: string

		// The Image expected for the Service Fabric Cluster, such as `Windows`.
		vm_image!: string

		// The upgrade mode for the Virtual Machine Scale Set updates that happen in all
		// Availability Zones at once.
		vmss_zonal_upgrade_mode?: string
	})

	#azure_active_directory: close({
		// The Azure Active Directory Client ID which should be used for the Client Application.
		client_application_id!: string

		// The Azure Active Directory Cluster Application ID.
		cluster_application_id!: string

		// The Azure Active Directory Tenant ID.
		tenant_id!: string
	})

	#certificate: close({
		// The Thumbprint of the Certificate.
		thumbprint!: string

		// The Secondary Thumbprint of the Certificate.
		thumbprint_secondary?: string

		// The X509 Store where the Certificate Exists, such as `My`.
		x509_store_name!: string
	})

	#certificate_common_names: close({
		common_names!: matchN(1, [
			_#defs."/$defs/certificate_common_names/$defs/common_names",
			list.MinItems(1) & [..._#defs."/$defs/certificate_common_names/$defs/common_names"],
		])

		// The X509 Store where the Certificate Exists, such as `My`.
		x509_store_name!: string
	})

	#client_certificate_common_name: close({
		// The common or subject name of the certificate.
		common_name!: string

		// Whether the Client Certificate has Admin Access to the cluster. Non-admin
		// clients can only perform read-only operations on the cluster.
		is_admin!: bool

		// The Issuer Thumbprint of the Certificate.
		issuer_thumbprint?: string
	})

	#client_certificate_thumbprint: close({
		// Whether the Client Certificate has Admin Access to the cluster. Non-admin
		// clients can only perform read-only operations on the cluster.
		is_admin!: bool

		// The Thumbprint associated with the Client Certificate.
		thumbprint!: string
	})

	#diagnostics_config: close({
		// The Blob Endpoint of the Storage Account.
		blob_endpoint!: string

		// The protected diagnostics storage key name, such as `StorageAccountKey1`.
		protected_account_key_name!: string

		// The Queue Endpoint of the Storage Account.
		queue_endpoint!: string

		// The name of the Storage Account where the Diagnostics should be sent to.
		storage_account_name!: string

		// The Table Endpoint of the Storage Account.
		table_endpoint!: string
	})

	#fabric_settings: close({
		// The name of the Fabric Setting, such as `Security` or `Federation`.
		name!: string

		// A map containing settings for the specified Fabric Setting.
		parameters?: [string]: string
	})

	#node_type: close({
		application_ports?: matchN(1, [
			_#defs."/$defs/node_type/$defs/application_ports",
			list.MaxItems(1) & [..._#defs."/$defs/node_type/$defs/application_ports"],
		])
		ephemeral_ports?: matchN(1, [
			_#defs."/$defs/node_type/$defs/ephemeral_ports",
			list.MaxItems(1) & [..._#defs."/$defs/node_type/$defs/ephemeral_ports"],
		])

		// The capacity tags applied to the nodes in the node type, the cluster Resource
		// Manager uses these tags to understand how much resource a node has.
		capacities?: [string]: string

		// The Port used for the Client Endpoint for this Node Type.
		client_endpoint_port!: number

		// The Durability Level for this Node Type.
		durability_level?: string

		// The Port used for the HTTP Endpoint for this Node Type.
		http_endpoint_port!: number

		// The number of nodes for this Node Type.
		instance_count!: number

		// Whether this is the primary node type.
		is_primary!: bool

		// Whether this node type should only run stateless services.
		is_stateless?: bool

		// Whether this node type spans across Availability Zones.
		multiple_availability_zones?: bool

		// The name of the Node Type.
		name!: string

		// The placement tags applied to nodes in the node type, which can be used to
		// indicate where certain services (workload) should run.
		placement_properties?: [string]: string

		// The Port used for the Reverse Proxy Endpoint for this Node Type.
		reverse_proxy_endpoint_port?: number
	})

	#reverse_proxy_certificate: close({
		// The Thumbprint of the Certificate.
		thumbprint!: string

		// The Secondary Thumbprint of the Certificate.
		thumbprint_secondary?: string

		// The X509 Store where the Certificate Exists, such as `My`.
		x509_store_name!: string
	})

	#reverse_proxy_certificate_common_names: close({
		common_names!: matchN(1, [
			_#defs."/$defs/reverse_proxy_certificate_common_names/$defs/common_names",
			list.MinItems(1) & [..._#defs."/$defs/reverse_proxy_certificate_common_names/$defs/common_names"],
		])

		// The X509 Store where the Certificate Exists, such as `My`.
		x509_store_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#upgrade_policy: close({
		delta_health_policy?: matchN(1, [
			_#defs."/$defs/upgrade_policy/$defs/delta_health_policy",
			list.MaxItems(1) & [..._#defs."/$defs/upgrade_policy/$defs/delta_health_policy"],
		])
		health_policy?: matchN(1, [
			_#defs."/$defs/upgrade_policy/$defs/health_policy",
			list.MaxItems(1) & [..._#defs."/$defs/upgrade_policy/$defs/health_policy"],
		])

		// Whether to restart the Service Fabric node even if only dynamic configurations have changed.
		force_restart_enabled?: bool

		// The duration, in `hh:mm:ss` string format, after which Service Fabric retries
		// the health check if the previous health check fails.
		health_check_retry_timeout?: string

		// The duration, in `hh:mm:ss` string format, that Service Fabric waits to
		// verify that the cluster is stable before it continues to the next upgrade
		// domain or completes the upgrade. This wait duration prevents undetected
		// changes of health right after the health check is performed.
		health_check_stable_duration?: string

		// The duration, in `hh:mm:ss` string format, that Service Fabric waits before
		// it performs the initial health check after it finishes the upgrade on the
		// upgrade domain.
		health_check_wait_duration?: string

		// The duration, in `hh:mm:ss` string format, that Service Fabric takes to
		// upgrade a single upgrade domain. After this period, the upgrade fails.
		upgrade_domain_timeout?: string

		// The duration, in `hh:mm:ss` string format, that Service Fabric waits for a
		// replica set to reconfigure into a safe state, if it is not already in a safe
		// state, before Service Fabric proceeds with the upgrade.
		upgrade_replica_set_check_timeout?: string

		// The duration, in `hh:mm:ss` string format, that Service Fabric takes for the
		// entire upgrade. After this period, the upgrade fails.
		upgrade_timeout?: string
	})

	_#defs: "/$defs/certificate_common_names/$defs/common_names": close({
		// The common or subject name of the certificate.
		certificate_common_name!: string

		// The Issuer Thumbprint of the Certificate.
		certificate_issuer_thumbprint?: string
	})

	_#defs: "/$defs/node_type/$defs/application_ports": close({
		// The end of the Application Port Range on this Node Type.
		end_port!: number

		// The start of the Application Port Range on this Node Type.
		start_port!: number
	})

	_#defs: "/$defs/node_type/$defs/ephemeral_ports": close({
		// The end of the Ephemeral Port Range on this Node Type.
		end_port!: number

		// The start of the Ephemeral Port Range on this Node Type.
		start_port!: number
	})

	_#defs: "/$defs/reverse_proxy_certificate_common_names/$defs/common_names": close({
		// The common or subject name of the certificate.
		certificate_common_name!: string

		// The Issuer Thumbprint of the Certificate.
		certificate_issuer_thumbprint?: string
	})

	_#defs: "/$defs/upgrade_policy/$defs/delta_health_policy": close({
		// The maximum tolerated percentage of delta unhealthy applications that can
		// have aggregated health states of error. If the current unhealthy
		// applications do not respect the percentage relative to the state at the
		// beginning of the upgrade, the cluster is unhealthy.
		max_delta_unhealthy_applications_percent?: number

		// The maximum tolerated percentage of delta unhealthy nodes that can have
		// aggregated health states of error. If the current unhealthy nodes do not
		// respect the percentage relative to the state at the beginning of the
		// upgrade, the cluster is unhealthy.
		max_delta_unhealthy_nodes_percent?: number

		// The maximum tolerated percentage of upgrade domain delta unhealthy nodes that
		// can have aggregated health state of error. If there is any upgrade domain
		// where the current unhealthy nodes do not respect the percentage relative to
		// the state at the beginning of the upgrade, the cluster is unhealthy.
		max_upgrade_domain_delta_unhealthy_nodes_percent?: number
	})

	_#defs: "/$defs/upgrade_policy/$defs/health_policy": close({
		// The maximum tolerated percentage of applications that can have aggregated
		// health state of error. If the upgrade exceeds this percentage, the cluster
		// is unhealthy.
		max_unhealthy_applications_percent?: number

		// The maximum tolerated percentage of nodes that can have aggregated health
		// states of error. If an upgrade exceeds this percentage, the cluster is
		// unhealthy.
		max_unhealthy_nodes_percent?: number
	})
}
