package res

import "list"

azurerm_active_directory_domain_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_active_directory_domain_service")
	close({
		initial_replica_set!: matchN(1, [
			#initial_replica_set,
			list.MaxItems(1) & list.MinItems(1) & [...#initial_replica_set],
		])
		notifications?: matchN(1, [#notifications, list.MaxItems(1) & [...#notifications]])
		secure_ldap?:   matchN(1, [#secure_ldap, list.MaxItems(1) & [...#secure_ldap]])
		security?:      matchN(1, [#security, list.MaxItems(1) & [...#security]])
		timeouts?:      #timeouts

		// A unique ID for the managed domain deployment.
		deployment_id?: string

		// The configuration type of this Active Directory Domain.
		domain_configuration_type?: string

		// The Active Directory domain to use. See [official
		// documentation](https://learn.microsoft.com/azure/active-directory-domain-services/tutorial-create-instance#create-a-managed-domain)
		// for constraints and recommendations.
		domain_name!: string

		// Whether to enable group-based filtered sync (also called scoped synchronisation).
		filtered_sync_enabled?: bool
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The display name for your managed Active Directory Domain Service resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Azure resource ID for the domain service.
		resource_id?: string

		// The SKU to use when provisioning the Domain Service resource.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		sync_owner?: string
		tenant_id?:  string
		version?:    number
	})

	#initial_replica_set: close({
		// A list of subnet IP addresses for the domain controllers in the initial
		// replica set, typically two.
		domain_controller_ip_addresses?: [...string]

		// The publicly routable IP address for the domain controllers in the initial replica set.
		external_access_ip_address?: string

		// A unique ID for the replica set.
		id?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The current service status for the initial replica set.
		service_status?: string

		// The ID of the subnet in which to place the initial replica set.
		subnet_id!: string
	})

	#notifications: close({
		// A list of additional email addresses to notify when there are alerts in the managed domain.
		additional_recipients?: [...string]

		// Whether to notify members of the _AAD DC Administrators_ group when there are
		// alerts in the managed domain.
		notify_dc_admins?: bool

		// Whether to notify all Global Administrators when there are alerts in the managed domain.
		notify_global_admins?: bool
	})

	#secure_ldap: close({
		// The expiry time of the certificate.
		certificate_expiry?: string

		// The thumbprint of the certificate.
		certificate_thumbprint?: string

		// Whether to enable secure LDAP for the managed domain. For more information,
		// see [official documentation on enabling
		// LDAPS](https://learn.microsoft.com/azure/active-directory-domain-services/tutorial-configure-ldaps),
		// paying particular attention to the section on network security to avoid
		// unnecessarily exposing your service to Internet-borne bruteforce attacks.
		enabled!: bool

		// Whether to enable external access to LDAPS over the Internet.
		external_access_enabled?: bool

		// The certificate/private key to use for LDAPS, as a base64-encoded
		// TripleDES-SHA1 encrypted PKCS#12 bundle (PFX file).
		pfx_certificate!: string

		// The password to use for decrypting the PKCS#12 bundle (PFX file).
		pfx_certificate_password!: string

		// The public certificate.
		public_certificate?: string
	})

	#security: close({
		// Whether to enable Kerberos Armoring.
		kerberos_armoring_enabled?: bool

		// Whether to enable Kerberos RC4 Encryption.
		kerberos_rc4_encryption_enabled?: bool

		// Whether to enable legacy NTLM v1 support.
		ntlm_v1_enabled?: bool

		// Whether to synchronize Kerberos password hashes to the managed domain.
		sync_kerberos_passwords?: bool

		// Whether to synchronize NTLM password hashes to the managed domain.
		sync_ntlm_passwords?: bool

		// Whether to synchronize on-premises password hashes to the managed domain.
		sync_on_prem_passwords?: bool

		// Whether to enable legacy TLS v1 support.
		tls_v1_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
