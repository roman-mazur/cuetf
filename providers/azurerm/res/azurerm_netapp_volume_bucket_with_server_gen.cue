package res

import "list"

azurerm_netapp_volume_bucket_with_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_volume_bucket_with_server")
	close({
		file_system_nfs_user?: matchN(1, [#file_system_nfs_user, list.MaxItems(1) & [...#file_system_nfs_user]])
		key_vault?:            matchN(1, [#key_vault, list.MaxItems(1) & [...#key_vault]])
		server!:               matchN(1, [#server, list.MaxItems(1) & list.MinItems(1) & [...#server]])
		timeouts?:             #timeouts

		// The CIFS username used by the bucket when accessing volume data over SMB.
		file_system_cifs_username?: string
		id?:                        string

		// The S3-compatible name of the bucket.
		name!: string

		// The volume sub-path mounted inside the bucket.
		path?: string

		// The bucket permission level.
		permissions?: string

		// The Common Name (CN) of the bucket server certificate.
		server_certificate_common_name?: string

		// The expiry date of the bucket server certificate, in RFC3339 format.
		server_certificate_expiry_date?: string

		// The IP address that backs the bucket endpoint.
		server_ip_address?: string

		// The credentials status of the bucket.
		status?: string

		// The ARM ID of the parent NetApp Volume the bucket attaches to.
		volume_id!: string
	})

	#file_system_nfs_user: close({
		// The POSIX group ID used by the bucket when accessing volume data over NFS.
		group_id!: number

		// The POSIX user ID used by the bucket when accessing volume data over NFS.
		user_id!: number
	})

	#key_vault: close({
		// The URI of the Azure Key Vault that stores the bucket server certificate.
		certificate_key_vault_uri!: string

		// The name of the certificate object inside the Key Vault.
		certificate_name!: string

		// The URI of the Azure Key Vault used to store the generated bucket access and
		// secret keys. May be the same vault as `certificate_key_vault_uri` but the
		// documentation recommends using two separate vaults.
		credentials_key_vault_uri!: string

		// The name of the secret in `credentials_key_vault_uri` that stores the
		// generated bucket credentials. The Key Vault Secret value is a JSON document
		// with `access_key_id` and `secret_access_key` properties.
		credentials_secret_name!: string
	})

	#server: close({
		certificate_pem?:                string
		fqdn!:                           string
		on_certificate_conflict_action?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
