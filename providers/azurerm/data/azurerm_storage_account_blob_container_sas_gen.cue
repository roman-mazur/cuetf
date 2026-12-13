package data

import "list"

azurerm_storage_account_blob_container_sas: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_account_blob_container_sas")
	close({
		permissions?: matchN(1, [#permissions, list.MaxItems(1) & [...#permissions]])
		timeouts?:    #timeouts

		// The `Cache-Control` response header that is sent when this SAS token is used.
		cache_control?: string

		// The connection string for the Storage Account to which this SAS applies.
		// Typically directly from the `primary_connection_string` attribute of a
		// terraform created `azurerm_storage_account` resource.
		connection_string!: string

		// Name of the container.
		container_name!: string

		// The `Content-Disposition` response header that is sent when this SAS token is used.
		content_disposition?: string

		// The `Content-Encoding` response header that is sent when this SAS token is used.
		content_encoding?: string

		// The `Content-Language` response header that is sent when this SAS token is used.
		content_language?: string

		// The `Content-Type` response header that is sent when this SAS token is used.
		content_type?: string

		// The expiration time and date of this SAS.
		expiry!: string

		// Only permit `https` access. If `false`, both `http` and `https` are permitted.
		https_only?: bool
		id?:         string

		// Single IPv4 address or range (connected with a dash) of IPv4 addresses.
		ip_address?: string

		// The computed Blob Container Shared Access Signature (SAS). The delimiter
		// character (`?`) For the query string is the prefix of `sas`.
		sas?: string

		// The starting time and date of validity of this SAS.
		start!: string
	})

	#permissions: close({
		add?:                     bool
		create?:                  bool
		delete?:                  bool
		delete_version?:          bool
		execute?:                 bool
		find?:                    bool
		list?:                    bool
		move?:                    bool
		ownership?:               bool
		permissions?:             bool
		read?:                    bool
		set_immutability_policy?: bool
		tags?:                    bool
		write?:                   bool
	})

	#timeouts: close({read?: string})
}
