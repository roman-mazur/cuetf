package res

import "list"

azurerm_vpn_server_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vpn_server_configuration")
	close({
		azure_active_directory_authentication?: matchN(1, [
			#azure_active_directory_authentication,
			[...#azure_active_directory_authentication],
		])
		client_revoked_certificate?: matchN(1, [#client_revoked_certificate, [...#client_revoked_certificate]])
		client_root_certificate?:    matchN(1, [#client_root_certificate, [...#client_root_certificate]])
		ipsec_policy?:               matchN(1, [#ipsec_policy, list.MaxItems(1) & [...#ipsec_policy]])
		radius?:                     matchN(1, [#radius, list.MaxItems(1) & [...#radius]])
		timeouts?:                   #timeouts
		id?:                         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this VPN Server Configuration.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A list of Authentication Types applicable for this VPN Server Configuration.
		vpn_authentication_types!: [...string]

		// A list of VPN Protocols to use for this Server Configuration.
		vpn_protocols?: [...string]
	})

	#azure_active_directory_authentication: close({
		// The Audience which should be used for authentication.
		audience!: string

		// The Issuer which should be used for authentication.
		issuer!: string

		// The Tenant which should be used for authentication.
		tenant!: string
	})

	#client_revoked_certificate: close({
		// A name used to uniquely identify this certificate.
		name!: string

		// The Thumbprint of the Certificate.
		thumbprint!: string
	})

	#client_root_certificate: close({
		name!:             string
		public_cert_data!: string
	})

	#ipsec_policy: close({
		// The DH Group, used in IKE Phase 1.
		dh_group!: string

		// The IKE encryption algorithm, used for IKE Phase 2.
		ike_encryption!: string

		// The IKE encryption integrity algorithm, used for IKE Phase 2.
		ike_integrity!: string

		// The IPSec encryption algorithm, used for IKE phase 1.
		ipsec_encryption!: string

		// The IPSec integrity algorithm, used for IKE phase 1.
		ipsec_integrity!: string

		// The Pfs Group, used in IKE Phase 2.
		pfs_group!: string

		// The IPSec Security Association payload size in KB for a Site-to-Site VPN tunnel.
		sa_data_size_kilobytes!: number

		// The IPSec Security Association lifetime in seconds for a Site-to-Site VPN tunnel.
		sa_lifetime_seconds!: number
	})

	#radius: close({
		client_root_certificate?: matchN(1, [
			_#defs."/$defs/radius/$defs/client_root_certificate",
			[..._#defs."/$defs/radius/$defs/client_root_certificate"],
		])
		server?: matchN(1, [_#defs."/$defs/radius/$defs/server", [..._#defs."/$defs/radius/$defs/server"]])
		server_root_certificate?: matchN(1, [
			_#defs."/$defs/radius/$defs/server_root_certificate",
			[..._#defs."/$defs/radius/$defs/server_root_certificate"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/radius/$defs/client_root_certificate": close({
		name!:       string
		thumbprint!: string
	})

	_#defs: "/$defs/radius/$defs/server": close({
		// The Address of the Radius Server.
		address!: string

		// The Score of the Radius Server determines the priority of the server. Ranges from 1 to 30.
		score!: number

		// The Secret used to communicate with the Radius Server.
		secret!: string
	})

	_#defs: "/$defs/radius/$defs/server_root_certificate": close({
		// A name used to uniquely identify this certificate.
		name!: string

		// The Public Key Data associated with the Certificate.
		public_cert_data!: string
	})
}
