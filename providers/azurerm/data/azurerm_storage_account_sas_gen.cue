package data

import "list"

azurerm_storage_account_sas: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_account_sas")
	close({
		permissions?:    matchN(1, [#permissions, list.MaxItems(1) & [...#permissions]])
		resource_types!: matchN(1, [#resource_types, list.MaxItems(1) & list.MinItems(1) & [...#resource_types]])
		services!:       matchN(1, [#services, list.MaxItems(1) & list.MinItems(1) & [...#services]])
		timeouts?:       #timeouts

		// The connection string for the Storage Account to which this SAS applies.
		// Typically directly from the `primary_connection_string` attribute of a
		// terraform created `azurerm_storage_account` resource.
		connection_string!: string

		// The expiration time and date of this SAS.
		expiry!: string

		// Only permit `https` access. If `false`, both `http` and `https` are permitted.
		https_only?: bool
		id?:         string

		// IP address, or a range of IP addresses, from which to accept requests. When
		// specifying a range, the range is inclusive.
		ip_addresses?: string

		// The computed Account Shared Access Signature (SAS).
		sas?: string

		// The signed storage service version to use to authorize requests made with this account SAS.
		signed_version?: string

		// The starting time and date of validity of this SAS.
		start!: string
	})

	#permissions: close({
		add?:     bool
		create?:  bool
		delete?:  bool
		filter?:  bool
		list?:    bool
		process?: bool
		read?:    bool
		tag?:     bool
		update?:  bool
		write?:   bool
	})

	#resource_types: close({
		container!: bool
		object!:    bool
		service!:   bool
	})

	#services: close({
		blob!:  bool
		file!:  bool
		queue!: bool
		table!: bool
	})

	#timeouts: close({read?: string})
}
