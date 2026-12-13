package res

import "list"

azurerm_hdinsight_hadoop_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_hdinsight_hadoop_cluster")
	close({
		component_version!: matchN(1, [
			#component_version,
			list.MaxItems(1) & list.MinItems(1) & [...#component_version],
		])
		compute_isolation?: matchN(1, [#compute_isolation, list.MaxItems(1) & [...#compute_isolation]])
		disk_encryption?:   matchN(1, [#disk_encryption, [...#disk_encryption]])
		extension?:         matchN(1, [#extension, list.MaxItems(1) & [...#extension]])
		gateway!:           matchN(1, [#gateway, list.MaxItems(1) & list.MinItems(1) & [...#gateway]])
		metastores?:        matchN(1, [#metastores, list.MaxItems(1) & [...#metastores]])
		monitor?:           matchN(1, [#monitor, list.MaxItems(1) & [...#monitor]])
		network?:           matchN(1, [#network, list.MaxItems(1) & [...#network]])
		private_link_configuration?: matchN(1, [
			#private_link_configuration,
			list.MaxItems(1) & [...#private_link_configuration],
		])
		roles!:                matchN(1, [#roles, list.MaxItems(1) & list.MinItems(1) & [...#roles]])
		security_profile?:     matchN(1, [#security_profile, list.MaxItems(1) & [...#security_profile]])
		storage_account?:      matchN(1, [#storage_account, [...#storage_account]])
		storage_account_gen2?: matchN(1, [#storage_account_gen2, list.MaxItems(1) & [...#storage_account_gen2]])
		timeouts?:             #timeouts

		// The Version of HDInsights which should be used for this Cluster.
		cluster_version!: string

		// The HTTPS Connectivity Endpoint for this HDInsight Hadoop Cluster.
		https_endpoint?: string
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string

		// Specifies the name for this HDInsight Hadoop Cluster.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SSH Connectivity Endpoint for this HDInsight Hadoop Cluster.
		ssh_endpoint?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Specifies the Tier which should be used for this HDInsight Hadoop Cluster.
		tier!: string

		// The minimal supported TLS version.
		tls_min_version!: string
	})

	#component_version: close({
		// The version of Hadoop which should be used for this HDInsight Hadoop Cluster.
		hadoop!: string
	})

	#compute_isolation: close({
		// This field indicates whether to enable compute isolation.
		compute_isolation_enabled?: bool

		// The name of the host SKU.
		host_sku?: string
	})

	#disk_encryption: close({
		// This is an algorithm identifier for encryption.
		encryption_algorithm?: string

		// This is an indicator to show whether resource disk encryption is enabled.
		encryption_at_host_enabled?: bool

		// The ID of the Key Vault Key.
		key_vault_key_id?: string

		// This is the resource ID of Managed Identity used to access the Key Vault.
		key_vault_managed_identity_id?: string
	})

	#extension: close({
		// The workspace ID of the Log Analytics extension.
		log_analytics_workspace_id!: string

		// The workspace key of the Log Analytics extension.
		primary_key!: string
	})

	#gateway: close({
		// The password used for the Ambari Portal.
		password!: string

		// The username used for the Ambari Portal.
		username!: string
	})

	#metastores: close({
		ambari?: matchN(1, [
			_#defs."/$defs/metastores/$defs/ambari",
			list.MaxItems(1) & [..._#defs."/$defs/metastores/$defs/ambari"],
		])
		hive?: matchN(1, [
			_#defs."/$defs/metastores/$defs/hive",
			list.MaxItems(1) & [..._#defs."/$defs/metastores/$defs/hive"],
		])
		oozie?: matchN(1, [
			_#defs."/$defs/metastores/$defs/oozie",
			list.MaxItems(1) & [..._#defs."/$defs/metastores/$defs/oozie"],
		])
	})

	#monitor: close({
		// The Operations Management Suite (OMS) workspace ID.
		log_analytics_workspace_id!: string

		// The Operations Management Suite (OMS) workspace key.
		primary_key!: string
	})

	#network: close({
		// The direction of the Resource Provider connection.
		connection_direction?: string

		// Whether the Private Link is enabled.
		private_link_enabled?: bool
	})

	#private_link_configuration: close({
		ip_configuration!: matchN(1, [
			_#defs."/$defs/private_link_configuration/$defs/ip_configuration",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/private_link_configuration/$defs/ip_configuration"],
		])

		// The ID of the Private Link Service group.
		group_id!: string

		// The name of the Private Link configuration.
		name!: string
	})

	#roles: close({
		edge_node?: matchN(1, [
			_#defs."/$defs/roles/$defs/edge_node",
			list.MaxItems(1) & [..._#defs."/$defs/roles/$defs/edge_node"],
		])
		head_node!: matchN(1, [
			_#defs."/$defs/roles/$defs/head_node",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/roles/$defs/head_node"],
		])
		worker_node!: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/roles/$defs/worker_node"],
		])
		zookeeper_node!: matchN(1, [
			_#defs."/$defs/roles/$defs/zookeeper_node",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/roles/$defs/zookeeper_node"],
		])
	})

	#security_profile: close({
		// The resource ID of the Azure Active Directory Domain Service.
		aadds_resource_id!: string

		// A list of the distinguished names for the cluster user groups.
		cluster_users_group_dns?: [...string]

		// The name of the Azure Active Directory Domain.
		domain_name!: string

		// The user password of the Azure Active Directory Domain.
		domain_user_password!: string

		// The username of the Azure Active Directory Domain.
		domain_username!: string

		// A list of the LDAPS URLs to communicate with the Azure Active Directory.
		ldaps_urls!: [...string]

		// The User Assigned Identity for the HDInsight Cluster.
		msi_resource_id!: string
	})

	#storage_account: close({
		// Whether this is the Default Storage Account for the HDInsight Hadoop Cluster.
		is_default!: bool

		// The ID of the Storage Account.
		storage_account_id?: string

		// The Access Key which should be used to connect to the Storage Account.
		storage_account_key!: string

		// The URL of the Storage Container.
		storage_container_url!: string
	})

	#storage_account_gen2: close({
		// The ID of the Gen2 Filesystem.
		filesystem_id!: string

		// Whether this is the Default Storage Account for the HDInsight Hadoop Cluster.
		is_default!: bool

		// The ID of the Storage Account.
		storage_account_id!: string

		// The ID of User Assigned Identity to use for accessing the Gen2 filesystem.
		user_assigned_identity_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/metastores/$defs/ambari": close({
		// The external metastore's existing SQL database.
		database_name!: string

		// The external metastore's existing SQL server admin password.
		password!: string

		// The fully-qualified domain name (FQDN) of the SQL server to use for the metastore.
		server!: string

		// The external metastore's existing SQL server admin username.
		username!: string
	})

	_#defs: "/$defs/metastores/$defs/hive": close({
		// The external metastore's existing SQL database.
		database_name!: string

		// The external metastore's existing SQL server admin password.
		password!: string

		// The fully-qualified domain name (FQDN) of the SQL server to use for the metastore.
		server!: string

		// The external metastore's existing SQL server admin username.
		username!: string
	})

	_#defs: "/$defs/metastores/$defs/oozie": close({
		// The external metastore's existing SQL database.
		database_name!: string

		// The external metastore's existing SQL server admin password.
		password!: string

		// The fully-qualified domain name (FQDN) of the SQL server to use for the metastore.
		server!: string

		// The external metastore's existing SQL server admin username.
		username!: string
	})

	_#defs: "/$defs/private_link_configuration/$defs/ip_configuration": close({
		// The name of the IP configuration.
		name!: string

		// Whether this IP configuration is primary.
		primary?: bool

		// The private IP address of the IP configuration.
		private_ip_address?: string

		// The private IP allocation method.
		private_ip_allocation_method?: string

		// The ID of the Subnet within the Virtual Network where the IP configuration should be provisioned.
		subnet_id?: string
	})

	_#defs: "/$defs/roles/$defs/edge_node": close({
		https_endpoints?: matchN(1, [
			_#defs."/$defs/roles/$defs/edge_node/$defs/https_endpoints",
			[..._#defs."/$defs/roles/$defs/edge_node/$defs/https_endpoints"],
		])
		install_script_action!: matchN(1, [
			_#defs."/$defs/roles/$defs/edge_node/$defs/install_script_action",
			list.MinItems(1) & [..._#defs."/$defs/roles/$defs/edge_node/$defs/install_script_action"],
		])
		uninstall_script_actions?: matchN(1, [
			_#defs."/$defs/roles/$defs/edge_node/$defs/uninstall_script_actions",
			[..._#defs."/$defs/roles/$defs/edge_node/$defs/uninstall_script_actions"],
		])

		// The number of instances which should be run for the Worker Nodes.
		target_instance_count!: number

		// The Size of the Virtual Machine which should be used as the Edge Nodes.
		vm_size!: string
	})

	_#defs: "/$defs/roles/$defs/edge_node/$defs/https_endpoints": close({
		// A list of access modes for the application.
		access_modes?: [...string]

		// The destination port to connect to.
		destination_port?: number

		// The value indicates whether the gateway authentication is enabled.
		disable_gateway_auth?: bool

		// The private IP address of the endpoint.
		private_ip_address?: string

		// The application's subdomain suffix.
		sub_domain_suffix?: string
	})

	_#defs: "/$defs/roles/$defs/edge_node/$defs/install_script_action": close({
		// The name of the install script action.
		name!: string

		// The parameters for the script.
		parameters?: string

		// The URI pointing to the script to run during the installation of the edge node.
		uri!: string
	})

	_#defs: "/$defs/roles/$defs/edge_node/$defs/uninstall_script_actions": close({
		// The name of the script action.
		name!: string

		// The parameters for the script provided.
		parameters?: string

		// The URI to the script.
		uri!: string
	})

	_#defs: "/$defs/roles/$defs/head_node": close({
		script_actions?: matchN(1, [
			_#defs."/$defs/roles/$defs/head_node/$defs/script_actions",
			[..._#defs."/$defs/roles/$defs/head_node/$defs/script_actions"],
		])

		// The password associated with the local administrator.
		password?: string

		// A set of SSH keys which should be used for the local administrator.
		ssh_keys?: [...string]

		// The ID of the subnet within the Virtual Network in which to provision the nodes.
		subnet_id?: string

		// The username of the local administrator.
		username!: string

		// The ID of the Virtual Network in which to provision the nodes.
		virtual_network_id?: string

		// The size of the Virtual Machine.
		vm_size!: string
	})

	_#defs: "/$defs/roles/$defs/head_node/$defs/script_actions": close({
		// The name of the script action.
		name!: string

		// The parameters for the script provided.
		parameters?: string

		// The URI to the script.
		uri!: string
	})

	_#defs: "/$defs/roles/$defs/worker_node": close({
		autoscale?: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node/$defs/autoscale",
			list.MaxItems(1) & [..._#defs."/$defs/roles/$defs/worker_node/$defs/autoscale"],
		])
		script_actions?: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node/$defs/script_actions",
			[..._#defs."/$defs/roles/$defs/worker_node/$defs/script_actions"],
		])

		// The password associated with the local administrator.
		password?: string

		// A set of SSH keys which should be used for the local administrator.
		ssh_keys?: [...string]

		// The ID of the subnet within the Virtual Network in which to provision the nodes.
		subnet_id?:             string
		target_instance_count!: number

		// The username of the local administrator.
		username!: string

		// The ID of the Virtual Network in which to provision the nodes.
		virtual_network_id?: string

		// The size of the Virtual Machine.
		vm_size!: string
	})

	_#defs: "/$defs/roles/$defs/worker_node/$defs/autoscale": close({
		capacity?: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/capacity",
			list.MaxItems(1) & [..._#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/capacity"],
		])
		recurrence?: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence",
			list.MaxItems(1) & [..._#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence"],
		])
	})

	_#defs: "/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/capacity": close({
		max_instance_count!: number
		min_instance_count!: number
	})

	_#defs: "/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence": close({
		schedule!: matchN(1, [
			_#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence/$defs/schedule",
			list.MinItems(1) & [
				..._#defs."/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence/$defs/schedule"
			],
		])
		timezone!: string
	})

	_#defs: "/$defs/roles/$defs/worker_node/$defs/autoscale/$defs/recurrence/$defs/schedule": close({
		days!:                  [...string]
		target_instance_count!: number
		time!:                  string
	})

	_#defs: "/$defs/roles/$defs/worker_node/$defs/script_actions": close({
		// The name of the script action.
		name!: string

		// The parameters for the script provided.
		parameters?: string

		// The URI to the script.
		uri!: string
	})

	_#defs: "/$defs/roles/$defs/zookeeper_node": close({
		script_actions?: matchN(1, [
			_#defs."/$defs/roles/$defs/zookeeper_node/$defs/script_actions",
			[..._#defs."/$defs/roles/$defs/zookeeper_node/$defs/script_actions"],
		])

		// The password associated with the local administrator.
		password?: string

		// A set of SSH keys which should be used for the local administrator.
		ssh_keys?: [...string]

		// The ID of the subnet within the Virtual Network in which to provision the nodes.
		subnet_id?: string

		// The username of the local administrator.
		username!: string

		// The ID of the Virtual Network in which to provision the nodes.
		virtual_network_id?: string

		// The size of the Virtual Machine.
		vm_size!: string
	})

	_#defs: "/$defs/roles/$defs/zookeeper_node/$defs/script_actions": close({
		// The name of the script action.
		name!: string

		// The parameters for the script provided.
		parameters?: string

		// The URI to the script.
		uri!: string
	})
}
