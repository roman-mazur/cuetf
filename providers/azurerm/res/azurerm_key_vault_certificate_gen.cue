package res

import "list"

azurerm_key_vault_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_certificate")
	close({
		certificate?:        matchN(1, [#certificate, list.MaxItems(1) & [...#certificate]])
		certificate_policy?: matchN(1, [#certificate_policy, list.MaxItems(1) & [...#certificate_policy]])
		timeouts?:           #timeouts
		certificate_attribute?: [...close({
			created?:        string
			enabled?:        bool
			expires?:        string
			not_before?:     string
			recovery_level?: string
			updated?:        string
		})]

		// The raw Key Vault Certificate data represented as a hexadecimal string.
		certificate_data?: string

		// The Base64 encoded Key Vault Certificate data.
		certificate_data_base64?: string

		// The ID of the Key Vault.
		key_vault_id!: string
		id?:           string

		// The name of the Key Vault Certificate.
		name!: string

		// The (Versioned) ID for this Key Vault Certificate. This property points to a
		// specific version of a Key Vault Certificate, as such using this won't
		// auto-rotate values if used in other Azure Services.
		resource_manager_id?: string

		// The Versionless ID of the Key Vault Certificate. This property allows other
		// Azure Services (that support it) to auto-rotate their value when the Key
		// Vault Certificate is updated.
		resource_manager_versionless_id?: string

		// The ID of the associated Key Vault Secret.
		secret_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The X509 Thumbprint of the Key Vault Certificate represented as a hexadecimal string.
		thumbprint?: string

		// The current version of the Key Vault Certificate.
		version?: string

		// The Base ID of the Key Vault Certificate.
		versionless_id?: string

		// The Base ID of the Key Vault Secret.
		versionless_secret_id?: string
	})

	#certificate: close({
		// The base64-encoded certificate contents.
		contents!: string

		// The password associated with the certificate.
		password?: string
	})

	#certificate_policy: close({
		issuer_parameters!: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/issuer_parameters",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/certificate_policy/$defs/issuer_parameters"],
		])
		key_properties!: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/key_properties",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/certificate_policy/$defs/key_properties"],
		])
		lifetime_action?: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/lifetime_action",
			[..._#defs."/$defs/certificate_policy/$defs/lifetime_action"],
		])
		secret_properties!: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/secret_properties",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/certificate_policy/$defs/secret_properties"],
		])
		x509_certificate_properties?: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/x509_certificate_properties",
			list.MaxItems(1) & [..._#defs."/$defs/certificate_policy/$defs/x509_certificate_properties"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/certificate_policy/$defs/issuer_parameters": close({
		// The name of the Certificate Issuer.
		name!: string
	})

	_#defs: "/$defs/certificate_policy/$defs/key_properties": close({
		// The curve to use when creating an `EC` key. This field will be required in a
		// future release if `key_type` is `EC` or `EC-HSM`.
		curve?: string

		// Whether this certificate is exportable.
		exportable!: bool

		// The size of the key used in the certificate. This property is required when using RSA keys.
		key_size?: number

		// The type of key.
		key_type!: string

		// Whether the key is reusable.
		reuse_key!: bool
	})

	_#defs: "/$defs/certificate_policy/$defs/lifetime_action": close({
		action!: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/lifetime_action/$defs/action",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/certificate_policy/$defs/lifetime_action/$defs/action"
			],
		])
		trigger!: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/lifetime_action/$defs/trigger",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/certificate_policy/$defs/lifetime_action/$defs/trigger"
			],
		])
	})

	_#defs: "/$defs/certificate_policy/$defs/lifetime_action/$defs/action": close({
		// The Type of action to be performed when the lifetime trigger is triggered.
		action_type!: string
	})

	_#defs: "/$defs/certificate_policy/$defs/lifetime_action/$defs/trigger": close({
		// The number of days before the Certificate expires that the action associated
		// with this Trigger should run.
		days_before_expiry?: number

		// The percentage at which during the Certificates Lifetime the action
		// associated with this Trigger should run.
		lifetime_percentage?: number
	})

	_#defs: "/$defs/certificate_policy/$defs/secret_properties": close({
		// The Content-Type of the Certificate, such as `application/x-pkcs12` for a PFX
		// or `application/x-pem-file` for a PEM.
		content_type!: string
	})

	_#defs: "/$defs/certificate_policy/$defs/x509_certificate_properties": close({
		subject_alternative_names?: matchN(1, [
			_#defs."/$defs/certificate_policy/$defs/x509_certificate_properties/$defs/subject_alternative_names",
			list.MaxItems(1) & [
				..._#defs."/$defs/certificate_policy/$defs/x509_certificate_properties/$defs/subject_alternative_names"
			],
		])

		// A list of Extended/Enhanced Key Usages.
		extended_key_usage?: [...string]

		// A list of uses associated with this Key.
		key_usage!: [...string]

		// The Certificate's Subject.
		subject!: string

		// The Certificates Validity Period in Months.
		validity_in_months!: number
	})

	_#defs: "/$defs/certificate_policy/$defs/x509_certificate_properties/$defs/subject_alternative_names": close({
		// A list of alternative DNS names (FQDNs) identified by the Certificate.
		dns_names?: [...string]

		// A list of email addresses identified by this Certificate.
		emails?: [...string]

		// A list of User Principal Names identified by the Certificate.
		upns?: [...string]
	})
}
