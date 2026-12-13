package res

import "list"

azurerm_kubernetes_automatic_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_automatic_cluster")
	close({
		api_server_access?: matchN(1, [#api_server_access, list.MaxItems(1) & [...#api_server_access]])
		hosted_system?:     matchN(1, [#hosted_system, list.MaxItems(1) & [...#hosted_system]])
		identity!:          matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		private_cluster?:   matchN(1, [#private_cluster, list.MaxItems(1) & [...#private_cluster]])
		service_mesh?:      matchN(1, [#service_mesh, list.MaxItems(1) & [...#service_mesh]])
		timeouts?:          #timeouts
		web_app_routing_ingress?: matchN(1, [#web_app_routing_ingress, list.MaxItems(1) & [...#web_app_routing_ingress]])

		// The current version running on the Azure Kubernetes Managed Cluster.
		current_kubernetes_version?: string

		// The FQDN of the Azure Kubernetes Managed Cluster.
		fully_qualified_domain_name?: string
		id?:                          string

		// Raw Kubernetes config to be used by
		// [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other
		// compatible tools.
		kube_config_raw?: string
		kube_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Managed Kubernetes Cluster to create.
		name!: string

		// The ID of the Resource Group containing the resources for this Managed Kubernetes Cluster.
		node_resource_group_id?: string

		// The OIDC issuer URL that is associated with the cluster.
		oidc_issuer_url?: string

		// The FQDN for the Azure Portal resources when Private Link has been enabled,
		// which is only resolvable inside the Virtual Network used by the Kubernetes
		// Cluster.
		portal_fully_qualified_domain_name?: string

		// The FQDN for the Kubernetes Cluster when Private Link has been enabled, which
		// is only resolvable inside the Virtual Network used by the Kubernetes
		// Cluster.
		private_fully_qualified_domain_name?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#api_server_access: close({
		// Set of authorized IP ranges to allow access to API server, e.g. `["198.51.100.0/24"]`.
		authorized_ip_ranges?: [...string]

		// The ID of the Subnet where the API server endpoint is delegated to. Is
		// required for bring your own networking.
		subnet_id?: string
	})

	#hosted_system: close({
		// The ID of the Subnet where the user nodes are hosted. Is required for bring your own networking.
		node_subnet_id!: string

		// The ID of the Subnet where the system nodes are hosted. Is required for bring
		// your own networking.
		system_node_subnet_id!: string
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

	#private_cluster: close({
		// The ID of the Private DNS Zone which should be used for this Kubernetes Cluster.
		private_dns_zone_id?: string

		// Provisions a Public FQDN for the private cluster.
		public_fully_qualified_domain_name_enabled?: bool
	})

	#service_mesh: close({
		certificate_authority?: matchN(1, [
			_#defs."/$defs/service_mesh/$defs/certificate_authority",
			list.MaxItems(1) & [..._#defs."/$defs/service_mesh/$defs/certificate_authority"],
		])

		// Enables Istio External Ingress Gateway.
		external_ingress_gateway_enabled?: bool

		// Enables Istio Internal Ingress Gateway.
		internal_ingress_gateway_enabled?: bool

		// The mechanism used to redirect application traffic to the Istio sidecar proxy.
		proxy_redirect_mechanism?: string

		// One to two Istio control plane revisions for managing minor upgrades using
		// the canary upgrade process. For example, create the resource with
		// `revisions` set to `["asm-1-27"]`. To start the canary upgrade, change
		// `revisions` to `["asm-1-27", "asm-1-28"]`. To roll back the canary upgrade,
		// revert to `["asm-1-27"]`. To confirm the upgrade, change to `["asm-1-28"]`.
		revisions!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#web_app_routing_ingress: close({
		// The ingress type for the default `NginxIngressController` custom resource.
		default_nginx_controller?: string

		// Resource IDs of the DNS zones to be associated with the Application Routing
		// add-on. Public and private DNS zones can be in different Resource Groups,
		// but all public DNS zones must be in the same Resource Group and all private
		// DNS zones must be in the same Resource Group.
		dns_zone_ids?: [...string]

		// Enables Istio as a Gateway API implementation.
		istio_enabled?: bool
		web_app_routing_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
	})

	_#defs: "/$defs/service_mesh/$defs/certificate_authority": close({
		// The certificate chain object name in Azure Key Vault.
		certificate_chain_object_name!: string

		// The intermediate certificate object name in Azure Key Vault.
		certificate_object_name!: string

		// The intermediate certificate private key object name in Azure Key Vault.
		key_object_name!: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The root certificate object name in Azure Key Vault.
		root_certificate_object_name!: string
	})
}
