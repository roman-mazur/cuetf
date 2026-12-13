package res

import "list"

azurerm_kusto_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_cluster")
	close({
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		language_extension?:   matchN(1, [#language_extension, [...#language_extension]])
		optimized_auto_scale?: matchN(1, [#optimized_auto_scale, list.MaxItems(1) & [...#optimized_auto_scale]])
		sku!:                  matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?:             #timeouts

		// List of allowed FQDNs (Fully Qualified Domain Name) for egress from Cluster.
		allowed_fqdns?: [...string]

		// The list of IPs in the format of CIDR allowed to connect to the cluster.
		allowed_ip_ranges?: [...string]

		// Whether the cluster could be automatically stopped (due to lack of data or no
		// activity for many days).
		auto_stop_enabled?: bool

		// The Kusto Cluster URI to be used for data ingestion.
		data_ingestion_uri?: string

		// Whether the cluster's disks are encrypted.
		disk_encryption_enabled?: bool

		// Whether the cluster's double encryption is enabled.
		double_encryption_enabled?: bool
		id?:                        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Kusto Cluster to create. Only lowercase Alphanumeric
		// characters allowed, starting with a letter.
		name!: string

		// Whether to restrict outbound network access.
		outbound_network_access_restricted?: bool

		// What public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6).
		public_ip_type?: string

		// Whether the public network access is enabled.
		public_network_access_enabled?: bool

		// Whether the purge operations are enabled.
		purge_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the streaming ingest is enabled.
		streaming_ingestion_enabled?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A list of tenant IDs that are trusted by the cluster. Use
		// `trusted_external_tenants = ["*"]` to explicitly allow all other tenants,
		// `trusted_external_tenants = ["MyTenantOnly"]` for only your tenant or
		// `trusted_external_tenants = ["<tenantId1>", "<tenantIdx>"]` to allow
		// specific other tenants.
		trusted_external_tenants?: [...string]

		// The FQDN of the Azure Kusto Cluster.
		uri?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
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

	#language_extension: close({
		// The language extension image.
		image!: string

		// The name of the language extension.
		name!: string
	})

	#optimized_auto_scale: close({
		// The maximum number of allowed instances.
		maximum_instances!: number

		// The minimum number of allowed instances.
		minimum_instances!: number
	})

	#sku: close({
		// The node count for the cluster. Boundaries depend on the SKU name.
		capacity?: number

		// The name of the SKU.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
