package data

azurerm_netapp_volume_bucket_with_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_volume_bucket_with_server")
	close({
		timeouts?: #timeouts

		// The CIFS username used by the bucket (only set when the bucket is configured for CIFS).
		file_system_cifs_username?: string
		file_system_nfs_user?: [...close({
			group_id?: number
			user_id?:  number
		})]

		// The name of the NetApp Volume Bucket.
		name!: string
		id?:   string

		// The ARM ID of the parent NetApp Volume.
		netapp_volume_id!: string
		key_vault?: [...close({
			certificate_key_vault_uri?: string
			certificate_name?:          string
			credentials_key_vault_uri?: string
			credentials_secret_name?:   string
		})]

		// The volume sub-path mounted inside the bucket.
		path?: string

		// The bucket permission level (`ReadOnly` or `ReadWrite`).
		permissions?: string

		// The Common Name (CN) of the bucket server certificate.
		server_certificate_common_name?: string

		// The expiry date of the bucket server certificate, in RFC3339 format.
		server_certificate_expiry_date?: string

		// The IP address that backs the bucket endpoint.
		server_ip_address?: string
		server?: [...close({
			certificate_pem?:                string
			fqdn?:                           string
			on_certificate_conflict_action?: string
		})]

		// The credentials status of the bucket.
		status?: string
	})

	#timeouts: close({read?: string})
}
