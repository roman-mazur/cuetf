package res

import "list"

azurerm_netapp_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_account")
	close({
		active_directory?:    matchN(1, [#active_directory, list.MaxItems(1) & [...#active_directory]])
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:            #timeouts
		id?:                  string
		location!:            string
		name!:                string
		resource_group_name!: string
		tags?: [string]: string
	})

	#active_directory: close({
		ldap_search_scope?: matchN(1, [
			_#defs."/$defs/active_directory/$defs/ldap_search_scope",
			list.MaxItems(1) & [..._#defs."/$defs/active_directory/$defs/ldap_search_scope"],
		])

		// Domain users to be added to the built-in Administrators Active Directory group.
		administrator_users?: [...string]

		// If enabled, AES encryption will be enabled for SMB communication.
		aes_encryption_enabled?: bool

		// Domain users to be added to the built-in Backup Operators Active Directory group.
		backup_users?: [...string]
		dns_servers!:  [...string]

		// Whether traffic between the Domain Controller and SMB server is encrypted.
		domain_controller_connection_encryption_enabled?: bool
		domain!:                                          string

		// Name of the Active Directory machine. This optional parameter is used only
		// while creating kerberos volume.
		kerberos_ad_name?: string

		// IP address of the KDC server (usually same the DC). This optional parameter
		// is used only while creating kerberos volume.
		kerberos_kdc_ip?: string

		// The preferred LDAP server IPs for the LDAP client.
		ldap_client_preferred_servers?: [...string]

		// Whether or not the LDAP traffic needs to be secured via TLS.
		ldap_over_tls_enabled?: bool

		// Whether or not the LDAP traffic needs to be signed.
		ldap_signing_enabled?: bool

		// If enabled, NFS client local users can also (in addition to LDAP users) access the NFS volumes.
		local_nfs_users_with_ldap_allowed?: bool

		// The Organizational Unit (OU) within the Windows Active Directory where machines will be created.
		organizational_unit?: string

		// Domain users to be given SeSecurityPrivilege privilege.
		security_users?: [...string]

		// When LDAP over SSL/TLS is enabled, the LDAP client is required to have base64
		// encoded Active Directory Certificate Service's self-signed root CA
		// certificate, this optional parameter is used only for dual protocol with
		// LDAP user-mapping volumes.
		server_root_ca_certificate?: string
		password!:                   string

		// The Active Directory site the service will limit Domain Controller discovery to.
		site_name?:       string
		smb_server_name!: string
		username!:        string
	})

	#identity: close({
		identity_ids?: [...string]
		principal_id?: string
		tenant_id?:    string
		type!:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/active_directory/$defs/ldap_search_scope": close({
		// The group DN, which overrides the base DN for group lookups.
		group_dn?: string

		// The custom LDAP search filter to be used when looking up group membership from LDAP server.
		group_membership_filter?: string

		// The user DN, which overrides the base DN for user lookups.
		user_dn?: string
	})
}
