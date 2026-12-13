package res

import "list"

azurerm_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account")
	close({
		azure_files_authentication?: matchN(1, [
			#azure_files_authentication,
			list.MaxItems(1) & [...#azure_files_authentication],
		])
		blob_properties?:      matchN(1, [#blob_properties, list.MaxItems(1) & [...#blob_properties]])
		custom_domain?:        matchN(1, [#custom_domain, list.MaxItems(1) & [...#custom_domain]])
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		immutability_policy?:  matchN(1, [#immutability_policy, list.MaxItems(1) & [...#immutability_policy]])
		network_rules?:        matchN(1, [#network_rules, list.MaxItems(1) & [...#network_rules]])
		routing?:              matchN(1, [#routing, list.MaxItems(1) & [...#routing]])
		sas_policy?:           matchN(1, [#sas_policy, list.MaxItems(1) & [...#sas_policy]])
		share_properties?:     matchN(1, [#share_properties, list.MaxItems(1) & [...#share_properties]])
		timeouts?:             #timeouts

		// The access tier for `BlobStorage`, `FileStorage` and `StorageV2` accounts.
		access_tier?:  string
		account_kind?: string

		// The type of replication to use for this Storage Account.
		account_replication_type!: string

		// The `account_replication_type` that the Storage Account is migrating to.
		account_replication_type_migrating_to?: string

		// Whether a replication type migration is in progress.
		account_replication_type_migration_in_progress?: bool

		// The Tier to use for this Storage Account. For `BlockBlobStorage` accounts
		// only `Premium` is valid. For `FileStorage` accounts only `Premium` is valid,
		// unless `provisioned_billing_model_version` is set to `V2`, in which case
		// `Standard` is also valid.
		account_tier!: string

		// Allow or disallow nested items within this Account to opt into being public.
		allow_nested_items_to_be_public?: bool

		// The permitted scope for copy operations between Storage Accounts.
		allowed_copy_scope?: string

		// Whether cross Tenant replication should be enabled.
		cross_tenant_replication_enabled?: bool

		// Which DNS endpoint type to use.
		dns_endpoint_type?:               string
		default_to_oauth_authentication?: bool

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// Boolean flag which forces HTTPS if enabled, see
		// [here](https://learn.microsoft.com/azure/storage/storage-require-secure-transfer/)
		// for more information.
		https_traffic_only_enabled?: bool

		// Whether infrastructure encryption is enabled.
		infrastructure_encryption_enabled?: bool

		// Whether Hierarchical Namespace is enabled.
		is_hns_enabled?: bool
		id?:             string

		// Whether Large File Shares are Enabled.
		large_file_share_enabled?: bool

		// Whether Local User is Enabled.
		local_user_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The minimum supported TLS version for the Storage Account.
		min_tls_version?: string

		// The name of the Storage Account. Only lowercase Alphanumeric characters
		// allowed. This must be unique across the entire Azure service, not just
		// within the Resource Group.
		name!: string

		// Whether NFSv3 protocol is enabled.
		nfsv3_enabled?: bool

		// The primary access key for the Storage Account.
		primary_access_key?: string

		// The connection string associated with the primary blob location.
		primary_blob_connection_string?: string

		// The endpoint URL for blob storage in the primary location.
		primary_blob_endpoint?: string

		// The hostname with port if applicable for blob storage in the primary location.
		primary_blob_host?: string

		// The internet routing endpoint URL for blob storage in the primary location.
		primary_blob_internet_endpoint?: string

		// The internet routing hostname with port if applicable for blob storage in the primary location.
		primary_blob_internet_host?: string

		// The microsoft routing endpoint URL for blob storage in the primary location.
		primary_blob_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for blob storage in the primary location.
		primary_blob_microsoft_host?: string

		// The connection string associated with the primary location.
		primary_connection_string?: string

		// The endpoint URL for DFS storage in the primary location.
		primary_dfs_endpoint?: string

		// The hostname with port if applicable for DFS storage in the primary location.
		primary_dfs_host?: string

		// The internet routing endpoint URL for DFS storage in the primary location.
		primary_dfs_internet_endpoint?: string

		// The internet routing hostname with port if applicable for DFS storage in the primary location.
		primary_dfs_internet_host?: string

		// The microsoft routing endpoint URL for DFS storage in the primary location.
		primary_dfs_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for DFS storage in the primary location.
		primary_dfs_microsoft_host?: string

		// The endpoint URL for file storage in the primary location.
		primary_file_endpoint?: string

		// The hostname with port if applicable for file storage in the primary location.
		primary_file_host?: string

		// The internet routing endpoint URL for file storage in the primary location.
		primary_file_internet_endpoint?: string

		// The internet routing hostname with port if applicable for file storage in the primary location.
		primary_file_internet_host?: string

		// The microsoft routing endpoint URL for file storage in the primary location.
		primary_file_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for file storage in the primary location.
		primary_file_microsoft_host?: string

		// The primary location of the Storage Account.
		primary_location?: string

		// The endpoint URL for queue storage in the primary location.
		primary_queue_endpoint?: string

		// The hostname with port if applicable for queue storage in the primary location.
		primary_queue_host?: string

		// The microsoft routing endpoint URL for queue storage in the primary location.
		primary_queue_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for queue storage in the primary location.
		primary_queue_microsoft_host?: string

		// The endpoint URL for table storage in the primary location.
		primary_table_endpoint?: string

		// The hostname with port if applicable for table storage in the primary location.
		primary_table_host?: string

		// The microsoft routing endpoint URL for table storage in the primary location.
		primary_table_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for table storage in the primary location.
		primary_table_microsoft_host?: string

		// The endpoint URL for web storage in the primary location.
		primary_web_endpoint?: string

		// The hostname with port if applicable for web storage in the primary location.
		primary_web_host?: string

		// The internet routing endpoint URL for web storage in the primary location.
		primary_web_internet_endpoint?: string

		// The internet routing hostname with port if applicable for web storage in the primary location.
		primary_web_internet_host?: string

		// The microsoft routing endpoint URL for web storage in the primary location.
		primary_web_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for web storage in the primary location.
		primary_web_microsoft_host?: string

		// The version of the **provisioned** billing model (e.g. when `account_kind =
		// "FileStorage"` for Storage File).
		provisioned_billing_model_version?: string

		// The encryption type of the queue service.
		queue_encryption_key_type?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary access key for the Storage Account.
		secondary_access_key?:  string
		public_network_access?: string

		// The connection string associated with the secondary blob location.
		secondary_blob_connection_string?: string

		// The endpoint URL for blob storage in the secondary location.
		secondary_blob_endpoint?: string

		// The hostname with port if applicable for blob storage in the secondary location.
		secondary_blob_host?: string

		// The internet routing endpoint URL for blob storage in the secondary location.
		secondary_blob_internet_endpoint?: string

		// The internet routing hostname with port if applicable for blob storage in the secondary location.
		secondary_blob_internet_host?: string

		// The microsoft routing endpoint URL for blob storage in the secondary location.
		secondary_blob_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for blob storage in
		// the secondary location.
		secondary_blob_microsoft_host?: string

		// The connection string associated with the secondary location.
		secondary_connection_string?: string

		// The endpoint URL for DFS storage in the secondary location.
		secondary_dfs_endpoint?: string

		// The hostname with port if applicable for DFS storage in the secondary location.
		secondary_dfs_host?: string

		// The internet routing endpoint URL for DFS storage in the secondary location.
		secondary_dfs_internet_endpoint?: string

		// The internet routing hostname with port if applicable for DFS storage in the secondary location.
		secondary_dfs_internet_host?: string

		// The microsoft routing endpoint URL for DFS storage in the secondary location.
		secondary_dfs_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for DFS storage in the secondary location.
		secondary_dfs_microsoft_host?: string

		// The endpoint URL for file storage in the secondary location.
		secondary_file_endpoint?: string

		// The hostname with port if applicable for file storage in the secondary location.
		secondary_file_host?: string

		// The internet routing endpoint URL for file storage in the secondary location.
		secondary_file_internet_endpoint?: string

		// The internet routing hostname with port if applicable for file storage in the secondary location.
		secondary_file_internet_host?: string

		// The microsoft routing endpoint URL for file storage in the secondary location.
		secondary_file_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for file storage in
		// the secondary location.
		secondary_file_microsoft_host?: string

		// The secondary location of the Storage Account.
		secondary_location?: string

		// The endpoint URL for queue storage in the secondary location.
		secondary_queue_endpoint?: string

		// The hostname with port if applicable for queue storage in the secondary location.
		secondary_queue_host?: string

		// The microsoft routing endpoint URL for queue storage in the secondary location.
		secondary_queue_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for queue storage in
		// the secondary location.
		secondary_queue_microsoft_host?: string

		// The endpoint URL for table storage in the secondary location.
		secondary_table_endpoint?: string

		// The hostname with port if applicable for table storage in the secondary location.
		secondary_table_host?: string

		// The microsoft routing endpoint URL for table storage in the secondary location.
		secondary_table_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for table storage in
		// the secondary location.
		secondary_table_microsoft_host?: string

		// The endpoint URL for web storage in the secondary location.
		secondary_web_endpoint?: string

		// The hostname with port if applicable for web storage in the secondary location.
		secondary_web_host?: string

		// The internet routing endpoint URL for web storage in the secondary location.
		secondary_web_internet_endpoint?: string

		// The internet routing hostname with port if applicable for web storage in the secondary location.
		secondary_web_internet_host?: string

		// The microsoft routing endpoint URL for web storage in the secondary location.
		secondary_web_microsoft_endpoint?: string

		// The microsoft routing hostname with port if applicable for web storage in the secondary location.
		secondary_web_microsoft_host?: string

		// Whether to enable SFTP for the Storage Account.
		sftp_enabled?: bool

		// Whether the Storage Account permits requests to be authorized with the
		// account access key via Shared Key. If false, then all requests, including
		// shared access signatures, must be authorized with Azure Active Directory
		// (Azure AD).
		shared_access_key_enabled?: bool

		// Whether Managed Identities can access SMB Azure file shares using OAuth.
		smb_oauth_enabled?: bool

		// The encryption type of the table service.
		table_encryption_key_type?: string

		// A mapping of tags to assign to the resource.
		tags?: [string]: string
	})

	#azure_files_authentication: close({
		active_directory?: matchN(1, [
			_#defs."/$defs/azure_files_authentication/$defs/active_directory",
			list.MaxItems(1) & [..._#defs."/$defs/azure_files_authentication/$defs/active_directory"],
		])

		// The default share level permissions applied to all users.
		default_share_level_permission?: string

		// The directory service used.
		directory_type!: string
	})

	#blob_properties: close({
		container_delete_retention_policy?: matchN(1, [
			_#defs."/$defs/blob_properties/$defs/container_delete_retention_policy",
			list.MaxItems(1) & [..._#defs."/$defs/blob_properties/$defs/container_delete_retention_policy"],
		])
		cors_rule?: matchN(1, [
			_#defs."/$defs/blob_properties/$defs/cors_rule",
			list.MaxItems(5) & [..._#defs."/$defs/blob_properties/$defs/cors_rule"],
		])
		delete_retention_policy?: matchN(1, [
			_#defs."/$defs/blob_properties/$defs/delete_retention_policy",
			list.MaxItems(1) & [..._#defs."/$defs/blob_properties/$defs/delete_retention_policy"],
		])
		restore_policy?: matchN(1, [
			_#defs."/$defs/blob_properties/$defs/restore_policy",
			list.MaxItems(1) & [..._#defs."/$defs/blob_properties/$defs/restore_policy"],
		])

		// Whether the blob service properties for change feed events is enabled.
		change_feed_enabled?: bool

		// The duration of change feed events retention in days. Setting this to null
		// (or omit this in the configuration file) indicates an infinite retention of
		// the change feed.
		change_feed_retention_in_days?: number

		// The API Version which should be used by default for requests to the Data
		// Plane API if an incoming request doesn't specify an API Version.
		default_service_version?: string

		// Whether the last access time based tracking is enabled.
		last_access_time_enabled?: bool

		// Whether versioning is enabled.
		versioning_enabled?: bool
	})

	#custom_domain: close({
		// The Custom Domain Name to use for the Storage Account, which will be validated by Azure.
		name!: string

		// Whether the Custom Domain Name should be validated by using indirect CNAME validation.
		use_subdomain?: bool
	})

	#customer_managed_key: close({
		// The ID of the Key Vault Key, supplying a version-less key ID will enable
		// auto-rotation of this key.
		key_vault_key_id!: string

		// The ID of a User Assigned Identity.
		user_assigned_identity_id!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#immutability_policy: close({
		// When enabled, new blocks can be written to an append blob while maintaining
		// immutability protection and compliance. Only new blocks can be added and any
		// existing blocks cannot be modified or deleted.
		allow_protected_append_writes!: bool

		// The immutability period for the blobs in the container since the policy creation, in days.
		period_since_creation_in_days!: number

		// The mode of the policy. `Disabled` state disables the policy, `Unlocked`
		// state allows increase and decrease of immutability retention time and also
		// allows toggling allowProtectedAppendWrites property, `Locked` state only
		// allows the increase of the immutability retention time. A policy can only be
		// created in a Disabled or Unlocked state and can be toggled between the two
		// states. Only a policy in an Unlocked state can transition to a Locked state
		// which cannot be reverted.
		state!: string
	})

	#network_rules: close({
		private_link_access?: matchN(1, [
			_#defs."/$defs/network_rules/$defs/private_link_access",
			[..._#defs."/$defs/network_rules/$defs/private_link_access"],
		])

		// Whether traffic is bypassed for Logging/Metrics/AzureServices.
		bypass?: [...string]

		// The default action of allow or deny when no other rules match.
		default_action!: string

		// List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are
		// allowed. /31 CIDRs, /32 CIDRs, and Private IP address ranges (as defined in
		// [RFC 1918](https://tools.ietf.org/html/rfc1918#section-3)), are not allowed.
		ip_rules?: [...string]

		// A list of resource IDs for subnets.
		virtual_network_subnet_ids?: [...string]
	})

	#routing: close({
		// The kind of network routing opted by the user.
		choice?: string

		// Whether internet routing storage endpoints should be published.
		publish_internet_endpoints?: bool

		// Whether Microsoft routing storage endpoints should be published.
		publish_microsoft_endpoints?: bool
	})

	#sas_policy: close({
		// The SAS expiration action.
		expiration_action?: string

		// The SAS expiration period in format of `DD.HH:MM:SS`.
		expiration_period!: string
	})

	#share_properties: close({
		cors_rule?: matchN(1, [
			_#defs."/$defs/share_properties/$defs/cors_rule",
			list.MaxItems(5) & [..._#defs."/$defs/share_properties/$defs/cors_rule"],
		])
		retention_policy?: matchN(1, [
			_#defs."/$defs/share_properties/$defs/retention_policy",
			list.MaxItems(1) & [..._#defs."/$defs/share_properties/$defs/retention_policy"],
		])
		smb?: matchN(1, [
			_#defs."/$defs/share_properties/$defs/smb",
			list.MaxItems(1) & [..._#defs."/$defs/share_properties/$defs/smb"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/azure_files_authentication/$defs/active_directory": close({
		// The domain GUID.
		domain_guid!: string

		// The primary domain that the AD DNS server is authoritative for.
		domain_name!: string

		// The security identifier (SID).
		domain_sid?: string

		// The Active Directory forest.
		forest_name?: string

		// The NetBIOS domain name.
		netbios_domain_name?: string

		// The security identifier (SID) for Azure Storage.
		storage_sid?: string
	})

	_#defs: "/$defs/blob_properties/$defs/container_delete_retention_policy": close({
		// The number of days that the container should be retained, between `1` and `365` days.
		days?: number
	})

	_#defs: "/$defs/blob_properties/$defs/cors_rule": close({
		// A list of headers that are allowed to be a part of the cross-origin request.
		allowed_headers!: [...string]

		// A list of HTTP methods that are allowed to be executed by the origin.
		allowed_methods!: [...string]

		// A list of origin domains that will be allowed by CORS.
		allowed_origins!: [...string]

		// A list of response headers that are exposed to CORS clients.
		exposed_headers!: [...string]

		// The number of seconds the client should cache a preflight response.
		max_age_in_seconds!: number
	})

	_#defs: "/$defs/blob_properties/$defs/delete_retention_policy": close({
		// The number of days that the blob should be retained, between `1` and `365` days.
		days?: number

		// Whether permanent deletion of the soft deleted blob versions and snapshots is allowed.
		permanent_delete_enabled?: bool
	})

	_#defs: "/$defs/blob_properties/$defs/restore_policy": close({
		// The number of days that the blob can be restored, between `1` and `365` days.
		// This must be less than the `days` specified for `delete_retention_policy`.
		days!: number
	})

	_#defs: "/$defs/network_rules/$defs/private_link_access": close({
		// The ID of the Azure resource that should be allowed access to the target Storage Account.
		endpoint_resource_id!: string

		// The tenant ID of the resource of the resource access rule to be granted access.
		endpoint_tenant_id?: string
	})

	_#defs: "/$defs/share_properties/$defs/cors_rule": close({
		// A list of headers that are allowed to be a part of the cross-origin request.
		allowed_headers!: [...string]

		// A list of HTTP methods that are allowed to be executed by the origin.
		allowed_methods!: [...string]

		// A list of origin domains that will be allowed by CORS.
		allowed_origins!: [...string]

		// A list of response headers that are exposed to CORS clients.
		exposed_headers!: [...string]

		// The number of seconds the client should cache a preflight response.
		max_age_in_seconds!: number
	})

	_#defs: "/$defs/share_properties/$defs/retention_policy": close({
		// The number of days that the `azurerm_storage_share` should be retained,
		// between `1` and `365` days.
		days?: number
	})

	_#defs: "/$defs/share_properties/$defs/smb": close({
		// A set of SMB authentication methods.
		authentication_types?: [...string]

		// A set of SMB channel encryption.
		channel_encryption_type?: [...string]

		// A set of Kerberos ticket encryption.
		kerberos_ticket_encryption_type?: [...string]

		// Whether multichannel is enabled. This is only supported on Premium Storage Accounts.
		multichannel_enabled?: bool

		// A set of SMB protocol versions.
		versions?: [...string]
	})
}
