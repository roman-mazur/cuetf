package data

azurerm_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_account")
	close({
		timeouts?: #timeouts

		// The access tier for `BlobStorage` accounts.
		access_tier?: string

		// The Kind of account.
		account_kind?: string

		// The type of replication used for this Storage Account.
		account_replication_type?: string

		// The Tier of this Storage Account.
		account_tier?: string

		// Whether nested items in the Storage Account are publicly accessible.
		allow_nested_items_to_be_public?: bool
		azure_files_authentication?: [...close({
			active_directory?: [...close({
				domain_guid?:         string
				domain_name?:         string
				domain_sid?:          string
				forest_name?:         string
				netbios_domain_name?: string
				storage_sid?:         string
			})]
			default_share_level_permission?: string
			directory_type?:                 string
		})]

		// Which DNS endpoint type is used.
		dns_endpoint_type?: string
		custom_domain?:     [...close({name?: string})]

		// Whether traffic is only allowed via HTTPS. See
		// [here](https://learn.microsoft.com/azure/storage/storage-require-secure-transfer/)
		// for more information.
		https_traffic_only_enabled?: bool

		// Whether infrastructure encryption is enabled. See
		// [here](https://learn.microsoft.com/azure/storage/common/infrastructure-encryption-enable/)
		// for more information.
		infrastructure_encryption_enabled?: bool

		// Whether Hierarchical Namespace is enabled.
		is_hns_enabled?: bool
		id?:             string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The minimum supported TLS version for this Storage Account.
		min_tls_version?: string

		// The name of the Storage Account.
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

		// The public network access setting of the Storage Account.
		public_network_access?: string

		// The encryption key type of the queue.
		queue_encryption_key_type?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary access key for the Storage Account.
		secondary_access_key?: string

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

		// Whether Managed Identities can access SMB Azure file shares using OAuth.
		smb_oauth_enabled?: bool

		// The encryption key type of the table.
		table_encryption_key_type?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
