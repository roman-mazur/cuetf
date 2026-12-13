package res

import "list"

azurerm_batch_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_batch_pool")
	close({
		auto_scale?: matchN(1, [#auto_scale, list.MaxItems(1) & [...#auto_scale]])
		container_configuration?: matchN(1, [#container_configuration, list.MaxItems(1) & [...#container_configuration]])
		data_disks?:            matchN(1, [#data_disks, [...#data_disks]])
		disk_encryption?:       matchN(1, [#disk_encryption, [...#disk_encryption]])
		extensions?:            matchN(1, [#extensions, [...#extensions]])
		fixed_scale?:           matchN(1, [#fixed_scale, list.MaxItems(1) & [...#fixed_scale]])
		identity?:              matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		mount?:                 matchN(1, [#mount, [...#mount]])
		network_configuration?: matchN(1, [#network_configuration, list.MaxItems(1) & [...#network_configuration]])
		node_placement?:        matchN(1, [#node_placement, [...#node_placement]])
		security_profile?:      matchN(1, [#security_profile, list.MaxItems(1) & [...#security_profile]])
		start_task?:            matchN(1, [#start_task, list.MaxItems(1) & [...#start_task]])
		storage_image_reference!: matchN(1, [
			#storage_image_reference,
			list.MaxItems(1) & list.MinItems(1) & [...#storage_image_reference],
		])
		task_scheduling_policy?: matchN(1, [#task_scheduling_policy, [...#task_scheduling_policy]])
		timeouts?:               #timeouts
		user_accounts?:          matchN(1, [#user_accounts, [...#user_accounts]])
		windows?:                matchN(1, [#windows, [...#windows]])

		// The name of the Batch Account in which the pool will be created.
		account_name!: string

		// The display name of the Batch pool.
		display_name?: string
		id?:           string

		// Whether the pool permits direct communication between nodes. This imposes
		// restrictions on which nodes can be assigned to the pool. Enabling this value
		// can reduce the chance of the requested number of nodes to be allocated in
		// the pool. Values allowed are `Disabled` and `Enabled`.
		inter_node_communication?: string

		// The type of on-premises license to be used when deploying the operating
		// system. This only applies to images that contain the Windows operating
		// system, and should only be used when you hold valid on-premises licenses for
		// the nodes which will be deployed. If omitted, no on-premises licensing
		// discount is applied. Values are: `Windows_Server` - The on-premises license
		// is for Windows Server. `Windows_Client` - The on-premises license is for
		// Windows Client.
		license_type?: string

		// The maximum number of tasks that can run concurrently on a single compute node in the pool.
		max_tasks_per_node?: number

		// A map of custom batch pool metadata.
		metadata?: [string]: string

		// The name of the Batch pool.
		name!: string

		// The SKU of the node agents that will be created in the Batch pool.
		node_agent_sku_id!: string

		// The ephemeral disk placement for operating system disk for all VMs in the
		// pool. This property can be used by user in the request to choose which
		// location the operating system should be in. e.g., cache disk space for
		// Ephemeral OS disk provisioning. For more information on Ephemeral OS disk
		// size requirements, refer to Ephemeral OS disk size requirements for Windows
		// VMs at
		// <https://learn.microsoft.com/azure/virtual-machines/windows/ephemeral-os-disks#size-requirements>
		// and Linux VMs at
		// <https://learn.microsoft.com/azure/virtual-machines/linux/ephemeral-os-disks#size-requirements>.
		os_disk_placement?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether to stop if there is a pending resize operation on this pool.
		stop_pending_resize_operation?: bool

		// The desired node communication mode for the pool.
		target_node_communication_mode?: string

		// The size of the VM created in the Batch pool.
		vm_size!: string
	})

	#auto_scale: close({
		// The interval to wait before evaluating if the pool needs to be scaled.
		evaluation_interval?: string

		// The autoscale formula that needs to be used for scaling the Batch pool.
		formula!: string
	})

	#container_configuration: close({
		// A list of container image names to use, as would be specified by `docker pull`.
		container_image_names?: [...string]

		// Additional container registries from which container images can be pulled by the pool's VMs.
		container_registries?: [...close({
			password?:                  string
			registry_server?:           string
			user_assigned_identity_id?: string
			user_name?:                 string
		})]

		// The type of container configuration.
		type?: string
	})

	#data_disks: close({
		// The caching mode of the data disk. `none` - The caching mode for the disk is
		// not enabled. `readOnly` - The caching mode for the disk is read only.
		// `readWrite` - The caching mode for the disk is read and write. For
		// information about the caching options see:
		// <https://blogs.msdn.microsoft.com/windowsazurestorage/2012/06/27/exploring-windows-azure-drives-disks-and-images/>.
		caching?: string

		// The initial disk size in GB when creating new data disk.
		disk_size_gb!: number

		// The LUN is used to uniquely identify each data disk. If attaching multiple
		// disks, each should have a distinct LUN.
		lun!: number

		// The Storage Account type to be used for the data disk.
		storage_account_type?: string
	})

	#disk_encryption: close({
		// On Linux pool, only `TemporaryDisk` is supported; on Windows pool, `OsDisk`
		// and `TemporaryDisk` must be specified.
		disk_encryption_target!: string
	})

	#extensions: close({
		// Whether the extension should use a newer minor version if one is available at
		// deployment time. Once deployed, however, the extension will not upgrade
		// minor versions unless redeployed, even with this property set to true.
		auto_upgrade_minor_version?: bool

		// Whether the extension should be automatically upgraded by the platform if
		// there is a newer version available.
		automatic_upgrade_enabled?: bool

		// The name of the Virtual Machine Extension.
		name!: string

		// JSON formatted protected settings for the extension, the value should be
		// encoded with
		// [`jsonencode`](https://developer.hashicorp.com/terraform/language/functions/jsonencode)
		// function. The extension can contain either `protected_settings` or
		// `provision_after_extensions` or no protected settings at all.
		protected_settings?: string

		// The collection of extension names. Collection of extension names after which
		// this extension needs to be provisioned.
		provision_after_extensions?: [...string]

		// The name of the extension handler publisher.
		publisher!: string

		// JSON formatted public settings for the extension, the value should be encoded
		// with
		// [`jsonencode`](https://developer.hashicorp.com/terraform/language/functions/jsonencode)
		// function.
		settings_json?: string

		// The type of the extensions.
		type!: string

		// The version of script handler.
		type_handler_version?: string
	})

	#fixed_scale: close({
		// It determines what to do with a node and its running task(s) if the pool size is decreasing.
		node_deallocation_method?: string

		// The timeout for resize operations.
		resize_timeout?: string

		// The number of nodes in the Batch pool.
		target_dedicated_nodes?: number

		// The number of low priority nodes in the Batch pool.
		target_low_priority_nodes?: number
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#mount: close({
		azure_blob_file_system?: matchN(1, [
			_#defs."/$defs/mount/$defs/azure_blob_file_system",
			list.MaxItems(1) & [..._#defs."/$defs/mount/$defs/azure_blob_file_system"],
		])
		azure_file_share?: matchN(1, [
			_#defs."/$defs/mount/$defs/azure_file_share",
			[..._#defs."/$defs/mount/$defs/azure_file_share"],
		])
		cifs_mount?: matchN(1, [_#defs."/$defs/mount/$defs/cifs_mount", [..._#defs."/$defs/mount/$defs/cifs_mount"]])
		nfs_mount?:  matchN(1, [_#defs."/$defs/mount/$defs/nfs_mount", [..._#defs."/$defs/mount/$defs/nfs_mount"]])
	})

	#network_configuration: close({
		endpoint_configuration?: matchN(1, [
			_#defs."/$defs/network_configuration/$defs/endpoint_configuration",
			[..._#defs."/$defs/network_configuration/$defs/endpoint_configuration"],
		])

		// Whether to enable accelerated networking.
		accelerated_networking_enabled?: bool

		// The scope of dynamic VNet assignment.
		dynamic_vnet_assignment_scope?: string

		// Type of public IP address provisioning.
		public_address_provisioning_type?: string

		// A list of public IP IDs that will be allocated to nodes.
		public_ips?: [...string]

		// The ARM resource identifier of the Virtual Network subnet which the compute
		// nodes of the pool will join.
		subnet_id?: string
	})

	#node_placement: close({
		// The placement policy for allocating nodes in the pool. `Regional`: All nodes
		// in the pool will be allocated in the same region; `Zonal`: Nodes in the pool
		// will be spread across different zones with the best effort balancing.
		policy?: string
	})

	#security_profile: close({
		// Whether to enable host encryption for the Virtual Machine or Virtual Machine
		// Scale Set. This will enable the encryption for all the disks including
		// Resource/Temp disk at host itself.
		host_encryption_enabled?: bool

		// Whether to enable secure boot for the Virtual Machine or Virtual Machine Scale Set.
		secure_boot_enabled?: bool

		// The security type of the Virtual Machine.
		security_type?: string

		// Whether to enable virtual trusted platform module (vTPM) for the Virtual
		// Machine or Virtual Machine Scale Set.
		vtpm_enabled?: bool
	})

	#start_task: close({
		container?: matchN(1, [
			_#defs."/$defs/start_task/$defs/container",
			[..._#defs."/$defs/start_task/$defs/container"],
		])
		resource_file?: matchN(1, [
			_#defs."/$defs/start_task/$defs/resource_file",
			[..._#defs."/$defs/start_task/$defs/resource_file"],
		])
		user_identity!: matchN(1, [
			_#defs."/$defs/start_task/$defs/user_identity",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/start_task/$defs/user_identity"],
		])

		// The command line executed by the start task.
		command_line!: string

		// A map of strings (key, value) that represents the environment variables to set in the start task.
		common_environment_properties?: [string]: string

		// The number of retries. If this is set to `0`, the Batch service does not
		// retry Tasks. If this is set to `-1`, the Batch service retries Batch Tasks
		// without limit.
		task_retry_maximum?: number

		// A flag that indicates if the Batch pool should wait for the start task to be completed.
		wait_for_success?: bool
	})

	#storage_image_reference: close({
		// The ID of the Custom Image which the Virtual Machines should be created from.
		// See [official
		// documentation](https://learn.microsoft.com/azure/batch/batch-custom-images)
		// for more details.
		id?: string

		// The offer of the image used to create the Virtual Machines.
		offer?: string

		// The publisher of the image used to create the Virtual Machines.
		publisher?: string

		// The SKU of the image used to create the Virtual Machines.
		sku?: string

		// The version of the image used to create the Virtual Machines.
		version?: string
	})

	#task_scheduling_policy: close({
		// `Pack` means as many tasks as possible (taskSlotsPerNode) should be assigned
		// to each node in the pool before any tasks are assigned to the next node in
		// the pool. `Spread` means that tasks should be assigned evenly across all
		// nodes in the pool.
		node_fill_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#user_accounts: close({
		linux_user_configuration?: matchN(1, [
			_#defs."/$defs/user_accounts/$defs/linux_user_configuration",
			[..._#defs."/$defs/user_accounts/$defs/linux_user_configuration"],
		])
		windows_user_configuration?: matchN(1, [
			_#defs."/$defs/user_accounts/$defs/windows_user_configuration",
			[..._#defs."/$defs/user_accounts/$defs/windows_user_configuration"],
		])

		// The elevation level of the user account. `NonAdmin` - The auto user is a
		// standard user without elevated access. `Admin` - The auto user is a user
		// with elevated access and operates with full Administrator permissions.
		elevation_level!: string

		// The name of the user account.
		name!: string

		// The password for the user account.
		password!: string
	})

	#windows: close({
		// Whether automatic updates are enabled on the Virtual Machine.
		enable_automatic_updates?: bool
	})

	_#defs: "/$defs/mount/$defs/azure_blob_file_system": close({
		// The Azure Storage Account key.
		account_key?: string

		// The Azure Storage Account name.
		account_name!: string

		// Additional command line options to pass to the mount command. These are `net
		// use` options in Windows and `mount` options in Linux.
		blobfuse_options?: string

		// The Azure Blob Storage Container name.
		container_name!: string

		// The ARM resource ID of the User Assigned Identity.
		identity_id?: string

		// The relative path on compute node where the file system will be mounted. All
		// file systems are mounted relative to the Batch mounts directory, accessible
		// via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
		relative_mount_path!: string

		// The Azure Storage SAS token.
		sas_key?: string
	})

	_#defs: "/$defs/mount/$defs/azure_file_share": close({
		// The Azure Storage Account key.
		account_key!: string

		// The Azure Storage Account name.
		account_name!: string

		// The Azure Files URL. This is of the form `https://{account}.file.core.windows.net/`.
		azure_file_url!: string

		// Additional command line options to pass to the mount command. These are `net
		// use` options in Windows and `mount` options in Linux.
		mount_options?: string

		// The relative path on compute node where the file system will be mounted. All
		// file systems are mounted relative to the Batch mounts directory, accessible
		// via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
		relative_mount_path!: string
	})

	_#defs: "/$defs/mount/$defs/cifs_mount": close({
		// Additional command line options to pass to the mount command. These are `net
		// use` options in Windows and `mount` options in Linux.
		mount_options?: string

		// The password to use for authentication against the CIFS file system.
		password!: string

		// The relative path on compute node where the file system will be mounted. All
		// file systems are mounted relative to the Batch mounts directory, accessible
		// via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
		relative_mount_path!: string

		// The URI of the file system to mount.
		source!: string

		// The user to use for authentication against the CIFS file system.
		user_name!: string
	})

	_#defs: "/$defs/mount/$defs/nfs_mount": close({
		// Additional command line options to pass to the mount command. These are `net
		// use` options in Windows and `mount` options in Linux.
		mount_options?: string

		// The relative path on compute node where the file system will be mounted. All
		// file systems are mounted relative to the Batch mounts directory, accessible
		// via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
		relative_mount_path!: string

		// The URI of the file system to mount.
		source!: string
	})

	_#defs: "/$defs/network_configuration/$defs/endpoint_configuration": close({
		network_security_group_rules?: matchN(1, [
			_#defs."/$defs/network_configuration/$defs/endpoint_configuration/$defs/network_security_group_rules",
			[..._#defs."/$defs/network_configuration/$defs/endpoint_configuration/$defs/network_security_group_rules"],
		])

		// The port number on the compute node. Acceptable values are between `1` and
		// `65535` except for `29876`, `29877` as these are reserved.
		backend_port!: number

		// The range of external ports that will be used to provide inbound access to
		// the backendPort on individual compute nodes in the format of `1000-1100`.
		// Acceptable values range between `1` and `65534` except ports from `50000` to
		// `55000` which are reserved by the Batch service. All ranges within a pool
		// must be distinct and cannot overlap.
		frontend_port_range!: string

		// The name of the endpoint. The name must be unique within a Batch pool, can
		// contain letters, numbers, underscores, periods, and hyphens. Names must
		// start with a letter or number, must end with a letter, number, or
		// underscore, and cannot exceed 77 characters.
		name!: string

		// The protocol of the endpoint.
		protocol!: string
	})

	_#defs: "/$defs/network_configuration/$defs/endpoint_configuration/$defs/network_security_group_rules": close({
		// The action that should be taken for a specified IP address, subnet range or tag.
		access!: string

		// The priority for this rule.
		priority!: number

		// The source address prefix or tag to match for the rule.
		source_address_prefix!: string

		// The source port ranges to match for the rule. Valid values `*` (for all ports
		// 0 - 65535) or arrays of ports or port ranges (i.e. `100-200`). The ports
		// should in the range of 0 to 65535 and the port ranges or ports can't
		// overlap. If any other values are provided the request fails with HTTP status
		// code 400.
		source_port_ranges?: [...string]
	})

	_#defs: "/$defs/start_task/$defs/container": close({
		registry?: matchN(1, [
			_#defs."/$defs/start_task/$defs/container/$defs/registry",
			[..._#defs."/$defs/start_task/$defs/container/$defs/registry"],
		])

		// The image to use to create the container in which the task will run. This is
		// the full image reference, as would be specified to `docker pull`. If no tag
		// is provided as part of the image name, the tag `:latest` is used as a
		// default.
		image_name!: string

		// Additional options to the container create command. These additional options
		// are supplied as arguments to the "docker create" command, in addition to
		// those controlled by the Batch Service.
		run_options?: string

		// A flag to indicate where the container task working directory is.
		working_directory?: string
	})

	_#defs: "/$defs/start_task/$defs/container/$defs/registry": close({
		// The password to log into the registry server.
		password?: string

		// The container registry URL.
		registry_server!: string

		// The reference to the User Assigned Identity to use to access an Azure
		// Container Registry instead of username and password.
		user_assigned_identity_id?: string

		// The user name to log into the registry server.
		user_name?: string
	})

	_#defs: "/$defs/start_task/$defs/resource_file": close({
		// The Storage Container name in the auto Storage Account.
		auto_storage_container_name?: string

		// The blob prefix to use when downloading blobs from an Azure Storage
		// Container. Only the blobs whose names begin with the specified prefix will
		// be downloaded. The property is valid only when `auto_storage_container_name`
		// or `storage_container_url` is used. This prefix can be a partial filename or
		// a subdirectory. If a prefix is not specified, all the files in the container
		// will be downloaded.
		blob_prefix?: string

		// The file permission mode represented as a string in octal format (e.g.
		// `"0644"`). This property applies only to files being downloaded to Linux
		// compute nodes. It will be ignored if it is specified for a `resource_file`
		// which will be downloaded to a Windows node. If this property is not
		// specified for a Linux node, then a default value of 0770 is applied to the
		// file.
		file_mode?: string

		// The location on the compute node to which to download the file, relative to
		// the task's working directory. If the `http_url` property is specified, the
		// `file_path` is required and describes the path which the file will be
		// downloaded to, including the filename. Otherwise, if the
		// `auto_storage_container_name` or `storage_container_url` property is
		// specified, `file_path` is optional and is the directory to download the
		// files to. In the case where `file_path` is used as a directory, any
		// directory structure already associated with the input data will be retained
		// in full and appended to the specified filePath directory. The specified
		// relative path cannot break out of the task's working directory (for example
		// by using `.`).
		file_path?: string

		// The URL of the file to download. If the URL is Azure Blob Storage, it must be
		// readable using anonymous access; that is, the Batch service does not present
		// any credentials when downloading the blob. There are two ways to get such a
		// URL for a blob in Azure storage: include a Shared Access Signature (SAS)
		// granting read permissions on the blob, or set the ACL for the blob or its
		// container to allow public access.
		http_url?: string

		// The URL of the blob container within Azure Blob Storage. This URL must be
		// readable and listable using anonymous access; that is, the Batch service
		// does not present any credentials when downloading the blob. There are two
		// ways to get such a URL for a blob in Azure storage: include a Shared Access
		// Signature (SAS) granting read and list permissions on the blob, or set the
		// ACL for the blob or its container to allow public access.
		storage_container_url?: string

		// An identity reference from pool's User Assigned Managed Identity list.
		user_assigned_identity_id?: string
	})

	_#defs: "/$defs/start_task/$defs/user_identity": close({
		auto_user?: matchN(1, [
			_#defs."/$defs/start_task/$defs/user_identity/$defs/auto_user",
			list.MaxItems(1) & [..._#defs."/$defs/start_task/$defs/user_identity/$defs/auto_user"],
		])

		// The username to be used by the Batch pool start task.
		user_name?: string
	})

	_#defs: "/$defs/start_task/$defs/user_identity/$defs/auto_user": close({
		// The elevation level of the user identity under which the start task runs.
		elevation_level?: string

		// The scope of the user identity under which the start task runs.
		scope?: string
	})

	_#defs: "/$defs/user_accounts/$defs/linux_user_configuration": close({
		// The user ID of the user account. The `uid` and `gid` properties must be
		// specified together or not at all. If not specified the underlying operating
		// system picks the uid.
		gid?: number

		// The SSH private key for the user account. The private key must not be
		// password protected. The private key is used to automatically configure
		// asymmetric-key based authentication for SSH between nodes in a Linux pool
		// when the pool's enableInterNodeCommunication property is true (it is ignored
		// if enableInterNodeCommunication is false). It does this by placing the key
		// pair into the user's .ssh directory. If not specified, password-less SSH is
		// not configured between nodes (no modification of the user's .ssh directory
		// is done).
		ssh_private_key?: string

		// The group ID for the user account. The `uid` and `gid` properties must be
		// specified together or not at all. If not specified the underlying operating
		// system picks the gid.
		uid?: number
	})

	_#defs: "/$defs/user_accounts/$defs/windows_user_configuration": close({
		// The login mode for the user.
		login_mode!: string
	})
}
