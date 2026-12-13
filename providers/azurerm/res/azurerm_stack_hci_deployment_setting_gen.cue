package res

import "list"

azurerm_stack_hci_deployment_setting: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_deployment_setting")
	close({
		scale_unit!: matchN(1, [#scale_unit, list.MinItems(1) & [...#scale_unit]])
		timeouts?:   #timeouts

		// A list of IDs of Azure ARC machine resource to be part of cluster.
		arc_resource_ids!: [...string]
		id?:               string

		// The ID of the Azure Stack HCI Cluster.
		stack_hci_cluster_id!: string

		// The deployment template version. The format must be a set of numbers
		// separated by dots such as `10.0.0.0`.
		version!: string
	})

	#scale_unit: close({
		cluster!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/cluster",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/cluster"],
		])
		host_network!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/host_network"],
		])
		infrastructure_network!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/infrastructure_network",
			list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/infrastructure_network"],
		])
		optional_service!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/optional_service",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/optional_service"],
		])
		physical_node!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/physical_node",
			list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/physical_node"],
		])
		storage!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/storage",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/storage"],
		])

		// The full name of the Active Directory Organizational Unit container object
		// prepared for the deployment, including the domain components. For example:
		// `OU=HCI01,DC=contoso,DC=com`.
		active_directory_organizational_unit_path!: string

		// Whether to enable BitLocker for boot volume. When set to `true`, BitLocker
		// XTS_AES 256-bit encryption is enabled for all data-at-rest on the OS volume
		// of your Azure Stack HCI cluster. This setting is TPM-hardware dependent.
		bitlocker_boot_volume_enabled?: bool

		// Whether to enable BitLocker for data volume. When set to `true`, BitLocker
		// XTS-AES 256-bit encryption is enabled for all data-at-rest on your Azure
		// Stack HCI cluster shared volumes.
		bitlocker_data_volume_enabled?: bool

		// Whether to enable credential guard.
		credential_guard_enabled?: bool

		// The FQDN for deploying cluster.
		domain_fqdn!: string

		// Whether to enable drift control. When set to `true`, the security baseline is
		// re-applied regularly.
		drift_control_enabled?: bool

		// Whether to enable DRTM protection. When set to `true`, Secure Boot is enabled
		// on your Azure HCI cluster. This setting is hardware dependent.
		drtm_protection_enabled?: bool

		// Whether to collect log data to facilitate quicker issue resolution.
		episodic_data_upload_enabled?: bool

		// Whether to store data sent to Microsoft in EU. The log and diagnostic data is
		// sent to the appropriate diagnostics servers depending upon where your
		// cluster resides. Setting this to `false` results in all data sent to
		// Microsoft to be stored outside of the EU.
		eu_location_enabled?: bool

		// Whether to enable HVCI protection. When set to `true`, Hypervisor-protected
		// Code Integrity is enabled on your Azure HCI cluster.
		hvci_protection_enabled?: bool

		// The name prefix to deploy cluster.
		name_prefix!: string

		// The URI to the Key Vault or secret store.
		secrets_location!: string

		// Whether to enable side channel mitigation. When set to `true`, all side
		// channel mitigations are enabled on your Azure HCI cluster.
		side_channel_mitigation_enabled?: bool

		// Whether to enable SMB cluster encryption. When set to `true`, cluster
		// east-west traffic is encrypted.
		smb_cluster_encryption_enabled?: bool

		// Whether to enable SMB signing. When set to `true`, the SMB default instance
		// requires sign in for the client and server services.
		smb_signing_enabled?: bool

		// Whether the telemetry data will be sent to Microsoft.
		streaming_data_client_enabled?: bool

		// Whether to enable WDAC. When set to `true`, applications and the code that
		// you can run on your Azure Stack HCI cluster are limited.
		wdac_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	_#defs: "/$defs/scale_unit/$defs/cluster": close({
		// The Azure blob service endpoint, for example, `core.windows.net`.
		azure_service_endpoint!: string

		// The Azure Storage Account name of the cloud witness for the Azure Stack HCI cluster.
		cloud_account_name!: string

		// The name of the cluster.
		name!: string

		// The fileshare path of the local witness for the Azure Stack HCI cluster.
		witness_path!: string

		// The type of the witness.
		witness_type!: string
	})

	_#defs: "/$defs/scale_unit/$defs/host_network": close({
		intent!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network/$defs/intent",
			list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/host_network/$defs/intent"],
		])
		storage_network!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network/$defs/storage_network",
			list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/host_network/$defs/storage_network"],
		])

		// Whether allows users to specify IPs and Mask for Storage NICs when Network
		// ATC is not assigning the IPs for storage automatically. Optional parameter
		// required only for [3 nodes switchless
		// deployments](https://learn.microsoft.com/azure-stack/hci/concepts/physical-network-requirements?tabs=overview%2C23H2reqs#using-switchless).
		storage_auto_ip_enabled?: bool

		// How the storage adapters between nodes are connected either switch or switch less.
		storage_connectivity_switchless_enabled?: bool
	})

	_#defs: "/$defs/scale_unit/$defs/host_network/$defs/intent": close({
		adapter_property_override?: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/adapter_property_override",
			list.MaxItems(1) & [
				..._#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/adapter_property_override"
			],
		])
		qos_policy_override?: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/qos_policy_override",
			list.MaxItems(1) & [..._#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/qos_policy_override"],
		])
		virtual_switch_configuration_override?: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/virtual_switch_configuration_override",
			list.MaxItems(1) & [
				..._#defs."/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/virtual_switch_configuration_override"
			],
		])

		// A list of ID of network interfaces used for the network intent.
		adapter!: [...string]

		// Whether to override adapter properties.
		adapter_property_override_enabled?: bool

		// The name of the intent.
		name!: string

		// Whether to override QoS policy.
		qos_policy_override_enabled?: bool

		// A list of network traffic types.
		traffic_type!: [...string]

		// Whether to override virtual switch configuration.
		virtual_switch_configuration_override_enabled?: bool
	})

	_#defs: "/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/adapter_property_override": close({
		// The jumbo frame size of the adapter. This parameter should only be modified
		// based on your OEM guidance.
		jumbo_packet?: string

		// The network direct of the adapter. This parameter should only be modified
		// based on your OEM guidance.
		network_direct?: string

		// The network direct technology of the adapter. This parameter should only be
		// modified based on your OEM guidance.
		network_direct_technology?: string
	})

	_#defs: "/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/qos_policy_override": close({
		// The percentage of the allocated storage traffic bandwidth. This parameter
		// should only be modified based on your OEM guidance.
		bandwidth_percentage_smb?: string

		// The Cluster traffic priority. This parameter should only be modified based on your OEM guidance.
		priority_value8021_action_cluster?: string

		// The Priority Flow Control where Data Center Bridging (DCB) is used. This
		// parameter should only be modified based on your OEM guidance.
		priority_value8021_action_smb?: string
	})

	_#defs: "/$defs/scale_unit/$defs/host_network/$defs/intent/$defs/virtual_switch_configuration_override": close({
		// The IoV enable status for Virtual Switch.
		enable_iov?: string

		// The load balancing algorithm for Virtual Switch.
		load_balancing_algorithm?: string
	})

	_#defs: "/$defs/scale_unit/$defs/host_network/$defs/storage_network": close({
		// The name of the storage network.
		name!: string

		// The name of the network adapter.
		network_adapter_name!: string

		// The ID for the VLAN storage network. This setting is applied to the network
		// interfaces that route the storage and VM migration traffic.
		vlan_id!: string
	})

	_#defs: "/$defs/scale_unit/$defs/infrastructure_network": close({
		ip_pool!: matchN(1, [
			_#defs."/$defs/scale_unit/$defs/infrastructure_network/$defs/ip_pool",
			list.MinItems(1) & [..._#defs."/$defs/scale_unit/$defs/infrastructure_network/$defs/ip_pool"],
		])

		// Whether DHCP is enabled for hosts and cluster IPs.
		dhcp_enabled?: bool

		// A list of IPv4 addresses of the DNS servers in your environment.
		dns_server!: [...string]

		// The default gateway that should be used for the provided IP address space.
		gateway!: string

		// The subnet mask that matches the provided IP address space.
		subnet_mask!: string
	})

	_#defs: "/$defs/scale_unit/$defs/infrastructure_network/$defs/ip_pool": close({
		// The starting IP address for the management network. A minimum of six free,
		// contiguous IPv4 addresses (excluding your host IPs) are needed for
		// infrastructure services such as clustering.
		ending_address!: string

		// The ending IP address for the management network. A minimum of six free,
		// contiguous IPv4 addresses (excluding your host IPs) are needed for
		// infrastructure services such as clustering.
		starting_address!: string
	})

	_#defs: "/$defs/scale_unit/$defs/optional_service": close({
		// The name of custom location. A custom location will be created after the deployment is completed.
		custom_location!: string
	})

	_#defs: "/$defs/scale_unit/$defs/physical_node": close({
		// The IPv4 address assigned to each physical server on your Azure Stack HCI cluster.
		ipv4_address!: string

		// The NETBIOS name of each physical server on your Azure Stack HCI cluster.
		name!: string
	})

	_#defs: "/$defs/scale_unit/$defs/storage": close({
		// The configuration mode of storage. If set to `Express` and your storage is
		// configured as per best practices based on the number of nodes in the
		// cluster.
		configuration_mode!: string
	})
}
