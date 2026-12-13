package data

cloudflare_zero_trust_access_identity_providers: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_zero_trust_access_identity_providers")
	close({
		// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
		account_id?: string

		// Max items to fetch, default: 1000
		max_items?: number

		// The items returned by the data source
		result?: matchN(1, [close({
			// The configuration parameters for the identity provider. To view the required
			// parameters for a specific provider, refer to our [developer
			// documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
			config?: close({
				// Your companies TLD
				apps_domain?: string

				// Add a list of attribute names that will be returned in the response header
				// from the Access callback.
				header_attributes?: matchN(1, [close({
					// attribute name from the IDP
					attribute_name?: string

					// header that will be added on the request to the origin
					header_name?: string
				}), [...close({
					// attribute name from the IDP
					attribute_name?: string

					// header that will be added on the request to the origin
					header_name?: string
				})]])

				// A list of SAML attribute names that will be added to your signed JWT token
				// and can be used in SAML policy rules.
				attributes?: [...string]

				// The authorization_endpoint URL of your IdP
				auth_url?: string

				// Your okta authorization server id
				authorization_server_id?: string

				// Your centrify account url
				centrify_account?: string

				// Your centrify app id
				centrify_app_id?: string

				// The jwks_uri endpoint of your IdP to allow the IdP keys to sign the tokens
				certs_url?: string

				// Custom claims
				claims?: [...string]

				// Your OAuth Client ID
				//
				// The client ID from the Duo Generic OIDC Relying Party metadata.
				client_id?: string

				// Your OAuth Client Secret
				//
				// The client secret from the Duo Generic OIDC Relying Party metadata.
				client_secret?: string

				// Should Cloudflare try to load authentication contexts from your account
				conditional_access_enabled?: bool

				// Your Azure directory uuid
				directory_id?: string

				// The attribute name for email in the SAML response.
				email_attribute_name?: string

				// The claim name for email in the id_token response.
				email_claim_name?: string

				// Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
				// SAML assertions using the certificate from the assigned certificate set.
				//
				// To enable encryption:
				// 1. Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`
				// 2. Set this field to `true` and include `saml_certificate_set_id` in the PUT request
				// 3. Configure the public certificate in your external Identity Provider
				//
				// Note: Requires `saml_certificate_set_id` to be set when `true`.
				enable_encryption?: bool

				// Asks the IdP to reauthenticate the user for each SAML authentication request.
				force_authn?: bool

				// X509 certificate to verify the signature in the SAML authentication response.
				// Mutually exclusive with `metadata_url`.
				idp_public_certs?: [...string]

				// The issuer URL from the Duo Generic OIDC Relying Party metadata.
				//
				// IdP Entity ID or Issuer URL
				issuer_url?: string

				// When enabled, the Access login page automatically prompts the user to
				// authenticate with a passkey.
				login_page_auto_prompt?: bool

				// The maximum URL length the IdP accepts for the SSO redirect URL.
				// When the constructed SSO URL would exceed this length, the RelayState
				// is stored server-side and a short nonce is passed to the IdP instead.
				// Set this if your IdP enforces a URL length limit.
				max_sso_url_length?: number

				// HTTPS URL of the IdP's SAML metadata document from which Access reads the
				// signing certificates used to verify SAML authentication responses. Mutually
				// exclusive with `idp_public_certs`.
				metadata_url?: string

				// Your okta account url
				okta_account?: string

				// Your OneLogin account url
				onelogin_account?: string

				// Your PingOne environment identifier
				ping_env_id?: string

				// Enable Proof Key for Code Exchange (PKCE)
				pkce_enabled?: bool

				// Indicates the type of user interaction that is required. prompt=login forces
				// the user to enter their credentials on that request, negating single-sign
				// on. prompt=none is the opposite. It ensures that the user isn't presented
				// with any interactive prompt. If the request can't be completed silently by
				// using single-sign on, the Microsoft identity platform returns an
				// interaction_required error. prompt=select_account interrupts single sign-on
				// providing account selection experience listing all the accounts either in
				// session or any remembered account or an option to choose to use a different
				// account altogether.
				//
				// Configures the prompt behavior for Google authentication.
				// Available values: "login", "select_account", "none", "consent".
				prompt?:       string
				redirect_url?: string

				// When enabled, only users who are members of your Cloudflare account can
				// authenticate through this identity provider. When disabled, any user with a
				// Cloudflare account can authenticate, subject to your Access policies.
				restrict_to_account_members?: bool

				// OAuth scopes
				scopes?: [...string]

				// Sign the SAML authentication request with Access credentials. To verify the
				// signature, use the public key from the Access certs endpoints.
				sign_request?: bool

				// URL to send the SAML authentication requests to
				sso_target_url?: string

				// Should Cloudflare try to load groups from your account
				support_groups?: bool

				// The token_endpoint URL of your IdP. Updates that change its origin (scheme,
				// host, or port) require client_secret in the request. Path-only changes do
				// not require client_secret.
				token_url?: string

				// Whether to use a previously authenticated Access email as a Google login hint
				// when exactly one email matches the Workspace domain.
				use_login_hint?: bool
			})

			// UUID.
			id?: string

			// The SAML encryption certificate set details, including current and previous certificates.
			// Only present for SAML identity providers with a certificate set assigned.
			saml_certificate_set?: close({
				// Timestamp when the certificate set was created
				created_at?: string

				// The currently active certificate used for encrypting SAML assertions
				current_certificate?: close({
					// Indicates whether this is the currently active certificate
					is_current?: bool

					// Certificate expiration date. Certificates are automatically rotated 30 days before expiration.
					not_after?: string

					// PEM-encoded X.509 certificate containing the public key.
					// Configure this certificate in your external SAML Identity Provider to enable encryption.
					public_certificate?: string

					// Unique identifier for the certificate
					uid?: string
				})

				// The previous certificate, maintained during rotation to ensure continuity.
				// Null if no rotation has occurred. Mirrors the structure of
				// `saml_certificate`.
				previous_certificate?: string

				// Unique identifier for the certificate set
				uid?: string

				// Timestamp when the certificate set was last updated (e.g., during rotation)
				updated_at?: string
			})

			// The name of the identity provider, shown to users on the login page.
			name?: string

			// The UID of the SAML encryption certificate set assigned to this Identity Provider.
			// Only present for SAML identity providers with encryption configured.
			// Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`.
			saml_certificate_set_id?: string

			// The configuration settings for enabling a System for Cross-Domain Identity
			// Management (SCIM) with the identity provider.
			scim_config?: close({
				// A flag to enable or disable SCIM for the identity provider.
				enabled?: bool

				// Indicates how a SCIM event updates a user identity used for policy
				// evaluation. Use "automatic" to automatically update a user's identity and
				// augment it with fields from the SCIM user resource. Use "reauth" to force
				// re-authentication on group membership updates, user identity update will
				// only occur after successful re-authentication. With "reauth" identities will
				// not contain fields from the SCIM user resource. With "no_action" identities
				// will not be changed by SCIM updates in any way and users will not be
				// prompted to reauthenticate.
				// Available values: "automatic", "reauth", "no_action".
				identity_update_behavior?: string

				// The base URL of Cloudflare's SCIM V2.0 API endpoint.
				scim_base_url?: string

				// A flag to remove a user's seat in Zero Trust when they have been
				// deprovisioned in the Identity Provider. This cannot be enabled unless
				// user_deprovision is also enabled.
				seat_deprovision?: bool

				// A read-only token generated when the SCIM integration is enabled for the
				// first time. It is redacted on subsequent requests. If you lose this you will
				// need to refresh it at /access/identity_providers/:idpID/refresh_scim_secret.
				secret?: string

				// A flag to enable revoking a user's session in Access and Gateway when they
				// have been deprovisioned in the Identity Provider.
				user_deprovision?: bool
			})

			// Indicates that the identity provider is immutable and cannot be updated or deleted via the API.
			read_only?: bool

			// The type of identity provider. To determine the value for a specific
			// provider, refer to our [developer
			// documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
			// Available values: "onetimepin", "azureAD", "saml", "centrify", "facebook",
			// "github", "google-apps", "google", "linkedin", "oidc", "duo", "okta",
			// "onelogin", "pingone", "yandex", "cloudflare", "passkeys".
			type?: string
		}), [...close({
			// The configuration parameters for the identity provider. To view the required
			// parameters for a specific provider, refer to our [developer
			// documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
			config?: close({
				// Your companies TLD
				apps_domain?: string

				// Add a list of attribute names that will be returned in the response header
				// from the Access callback.
				header_attributes?: matchN(1, [close({
					// attribute name from the IDP
					attribute_name?: string

					// header that will be added on the request to the origin
					header_name?: string
				}), [...close({
					// attribute name from the IDP
					attribute_name?: string

					// header that will be added on the request to the origin
					header_name?: string
				})]])

				// A list of SAML attribute names that will be added to your signed JWT token
				// and can be used in SAML policy rules.
				attributes?: [...string]

				// The authorization_endpoint URL of your IdP
				auth_url?: string

				// Your okta authorization server id
				authorization_server_id?: string

				// Your centrify account url
				centrify_account?: string

				// Your centrify app id
				centrify_app_id?: string

				// The jwks_uri endpoint of your IdP to allow the IdP keys to sign the tokens
				certs_url?: string

				// Custom claims
				claims?: [...string]

				// Your OAuth Client ID
				//
				// The client ID from the Duo Generic OIDC Relying Party metadata.
				client_id?: string

				// Your OAuth Client Secret
				//
				// The client secret from the Duo Generic OIDC Relying Party metadata.
				client_secret?: string

				// Should Cloudflare try to load authentication contexts from your account
				conditional_access_enabled?: bool

				// Your Azure directory uuid
				directory_id?: string

				// The attribute name for email in the SAML response.
				email_attribute_name?: string

				// The claim name for email in the id_token response.
				email_claim_name?: string

				// Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
				// SAML assertions using the certificate from the assigned certificate set.
				//
				// To enable encryption:
				// 1. Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`
				// 2. Set this field to `true` and include `saml_certificate_set_id` in the PUT request
				// 3. Configure the public certificate in your external Identity Provider
				//
				// Note: Requires `saml_certificate_set_id` to be set when `true`.
				enable_encryption?: bool

				// Asks the IdP to reauthenticate the user for each SAML authentication request.
				force_authn?: bool

				// X509 certificate to verify the signature in the SAML authentication response.
				// Mutually exclusive with `metadata_url`.
				idp_public_certs?: [...string]

				// The issuer URL from the Duo Generic OIDC Relying Party metadata.
				//
				// IdP Entity ID or Issuer URL
				issuer_url?: string

				// When enabled, the Access login page automatically prompts the user to
				// authenticate with a passkey.
				login_page_auto_prompt?: bool

				// The maximum URL length the IdP accepts for the SSO redirect URL.
				// When the constructed SSO URL would exceed this length, the RelayState
				// is stored server-side and a short nonce is passed to the IdP instead.
				// Set this if your IdP enforces a URL length limit.
				max_sso_url_length?: number

				// HTTPS URL of the IdP's SAML metadata document from which Access reads the
				// signing certificates used to verify SAML authentication responses. Mutually
				// exclusive with `idp_public_certs`.
				metadata_url?: string

				// Your okta account url
				okta_account?: string

				// Your OneLogin account url
				onelogin_account?: string

				// Your PingOne environment identifier
				ping_env_id?: string

				// Enable Proof Key for Code Exchange (PKCE)
				pkce_enabled?: bool

				// Indicates the type of user interaction that is required. prompt=login forces
				// the user to enter their credentials on that request, negating single-sign
				// on. prompt=none is the opposite. It ensures that the user isn't presented
				// with any interactive prompt. If the request can't be completed silently by
				// using single-sign on, the Microsoft identity platform returns an
				// interaction_required error. prompt=select_account interrupts single sign-on
				// providing account selection experience listing all the accounts either in
				// session or any remembered account or an option to choose to use a different
				// account altogether.
				//
				// Configures the prompt behavior for Google authentication.
				// Available values: "login", "select_account", "none", "consent".
				prompt?:       string
				redirect_url?: string

				// When enabled, only users who are members of your Cloudflare account can
				// authenticate through this identity provider. When disabled, any user with a
				// Cloudflare account can authenticate, subject to your Access policies.
				restrict_to_account_members?: bool

				// OAuth scopes
				scopes?: [...string]

				// Sign the SAML authentication request with Access credentials. To verify the
				// signature, use the public key from the Access certs endpoints.
				sign_request?: bool

				// URL to send the SAML authentication requests to
				sso_target_url?: string

				// Should Cloudflare try to load groups from your account
				support_groups?: bool

				// The token_endpoint URL of your IdP. Updates that change its origin (scheme,
				// host, or port) require client_secret in the request. Path-only changes do
				// not require client_secret.
				token_url?: string

				// Whether to use a previously authenticated Access email as a Google login hint
				// when exactly one email matches the Workspace domain.
				use_login_hint?: bool
			})

			// UUID.
			id?: string

			// The SAML encryption certificate set details, including current and previous certificates.
			// Only present for SAML identity providers with a certificate set assigned.
			saml_certificate_set?: close({
				// Timestamp when the certificate set was created
				created_at?: string

				// The currently active certificate used for encrypting SAML assertions
				current_certificate?: close({
					// Indicates whether this is the currently active certificate
					is_current?: bool

					// Certificate expiration date. Certificates are automatically rotated 30 days before expiration.
					not_after?: string

					// PEM-encoded X.509 certificate containing the public key.
					// Configure this certificate in your external SAML Identity Provider to enable encryption.
					public_certificate?: string

					// Unique identifier for the certificate
					uid?: string
				})

				// The previous certificate, maintained during rotation to ensure continuity.
				// Null if no rotation has occurred. Mirrors the structure of
				// `saml_certificate`.
				previous_certificate?: string

				// Unique identifier for the certificate set
				uid?: string

				// Timestamp when the certificate set was last updated (e.g., during rotation)
				updated_at?: string
			})

			// The name of the identity provider, shown to users on the login page.
			name?: string

			// The UID of the SAML encryption certificate set assigned to this Identity Provider.
			// Only present for SAML identity providers with encryption configured.
			// Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`.
			saml_certificate_set_id?: string

			// The configuration settings for enabling a System for Cross-Domain Identity
			// Management (SCIM) with the identity provider.
			scim_config?: close({
				// A flag to enable or disable SCIM for the identity provider.
				enabled?: bool

				// Indicates how a SCIM event updates a user identity used for policy
				// evaluation. Use "automatic" to automatically update a user's identity and
				// augment it with fields from the SCIM user resource. Use "reauth" to force
				// re-authentication on group membership updates, user identity update will
				// only occur after successful re-authentication. With "reauth" identities will
				// not contain fields from the SCIM user resource. With "no_action" identities
				// will not be changed by SCIM updates in any way and users will not be
				// prompted to reauthenticate.
				// Available values: "automatic", "reauth", "no_action".
				identity_update_behavior?: string

				// The base URL of Cloudflare's SCIM V2.0 API endpoint.
				scim_base_url?: string

				// A flag to remove a user's seat in Zero Trust when they have been
				// deprovisioned in the Identity Provider. This cannot be enabled unless
				// user_deprovision is also enabled.
				seat_deprovision?: bool

				// A read-only token generated when the SCIM integration is enabled for the
				// first time. It is redacted on subsequent requests. If you lose this you will
				// need to refresh it at /access/identity_providers/:idpID/refresh_scim_secret.
				secret?: string

				// A flag to enable revoking a user's session in Access and Gateway when they
				// have been deprovisioned in the Identity Provider.
				user_deprovision?: bool
			})

			// Indicates that the identity provider is immutable and cannot be updated or deleted via the API.
			read_only?: bool

			// The type of identity provider. To determine the value for a specific
			// provider, refer to our [developer
			// documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
			// Available values: "onetimepin", "azureAD", "saml", "centrify", "facebook",
			// "github", "google-apps", "google", "linkedin", "oidc", "duo", "okta",
			// "onelogin", "pingone", "yandex", "cloudflare", "passkeys".
			type?: string
		})]])

		// Indicates to Access to only retrieve identity providers that have the System
		// for Cross-Domain Identity Management (SCIM) enabled.
		scim_enabled?: string

		// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
		zone_id?: string
	})
}
