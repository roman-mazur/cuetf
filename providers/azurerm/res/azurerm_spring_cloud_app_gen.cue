package res

import "list"

azurerm_spring_cloud_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_app")
	close({
		custom_persistent_disk?: matchN(1, [#custom_persistent_disk, [...#custom_persistent_disk]])
		identity?:               matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ingress_settings?:       matchN(1, [#ingress_settings, list.MaxItems(1) & [...#ingress_settings]])
		persistent_disk?:        matchN(1, [#persistent_disk, list.MaxItems(1) & [...#persistent_disk]])
		timeouts?:               #timeouts

		// A JSON object that contains the addon configurations of the Spring Cloud Service.
		addon_json?: string

		// The Fully Qualified DNS Name of the Spring Application in the service.
		fqdn?: string

		// Whether only HTTPS is allowed.
		https_only?: bool
		id?:         string

		// Whether the Spring Cloud Application should have a public endpoint.
		is_public?: bool

		// The name of the Spring Cloud Application.
		name!: string

		// Whether the app in a Virtual Network injected instance exposes an endpoint
		// that is accessible from the internet.
		public_endpoint_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Spring Cloud Service resource.
		service_name!: string

		// Whether End to End TLS is Enabled.
		tls_enabled?: bool

		// The public endpoint of the Spring Cloud Application.
		url?: string
	})

	#custom_persistent_disk: close({
		// These are the mount options for a persistent disk.
		mount_options?: [...string]

		// The mount path of the persistent disk.
		mount_path!: string

		// Whether the persistent disk is a readOnly one.
		read_only_enabled?: bool

		// The share name of the Azure File share.
		share_name!: string

		// The name of the Spring Cloud Storage.
		storage_name!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#ingress_settings: close({
		// How ingress should communicate with this app backend service.
		backend_protocol?: string

		// The ingress read time out in seconds.
		read_timeout_in_seconds?: number

		// The ingress send time out in seconds.
		send_timeout_in_seconds?: number

		// The type of the affinity, set this to `Cookie` to enable session affinity.
		session_affinity?: string

		// The time in seconds until the cookie expires.
		session_cookie_max_age?: number
	})

	#persistent_disk: close({
		// The mount path of the persistent disk.
		mount_path?: string

		// The size of the persistent disk in GB.
		size_in_gb!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
