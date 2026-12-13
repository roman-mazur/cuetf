package res

import "list"

azurerm_data_factory_linked_service_sftp: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_sftp")
	close({
		key_vault_password?: matchN(1, [#key_vault_password, [...#key_vault_password]])
		key_vault_private_key_content_base64?: matchN(1, [
			#key_vault_private_key_content_base64,
			list.MaxItems(1) & [...#key_vault_private_key_content_base64],
		])
		key_vault_private_key_passphrase?: matchN(1, [
			#key_vault_private_key_passphrase,
			list.MaxItems(1) & [...#key_vault_private_key_passphrase],
		])
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The type of authentication used to connect to the SFTP server.
		authentication_type!: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string

		// The SFTP server hostname.
		host!: string

		// The host key fingerprint of the SFTP server.
		host_key_fingerprint?: string
		id?:                   string

		// The name of the integration runtime to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// Password to log on to the SFTP Server for Basic Authentication.
		password?: string

		// The TCP port number that the SFTP server uses to listen for client connection.
		port!: number

		// The Base64 encoded private key content in OpenSSH format used to log on to the SFTP server.
		private_key_content_base64?: string

		// The passphrase for the private key if the key is encrypted.
		private_key_passphrase?: string

		// The absolute path to the private key file that the self-hosted integration runtime can access.
		private_key_path?: string

		// Whether to validate host key fingerprint while connecting. If set to `false`,
		// `host_key_fingerprint` must also be set.
		skip_host_key_validation?: bool

		// The username used to log on to the SFTP server.
		username!: string
	})

	#key_vault_password: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The name of the secret containing the password.
		secret_name!: string
	})

	#key_vault_private_key_content_base64: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The name of the secret containing the Base64 encoded SSH private key.
		secret_name!: string
	})

	#key_vault_private_key_passphrase: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The name of the secret containing the SSH private key passphrase.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
