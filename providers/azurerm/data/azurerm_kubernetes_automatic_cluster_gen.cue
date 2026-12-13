package data

azurerm_kubernetes_automatic_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kubernetes_automatic_cluster")
	close({
		timeouts?: #timeouts
		api_server_access?: [...close({
			authorized_ip_ranges?: [...string]
			subnet_id?:            string
		})]

		// Contains the current version of Kubernetes running on the Cluster.
		current_kubernetes_version?: string

		// The DNS Prefix of the Managed Kubernetes Automatic Cluster.
		dns_prefix?: string

		// The FQDN of the Managed Kubernetes Automatic Cluster.
		fully_qualified_domain_name?: string

		// Base64 encoded Kubernetes configuration.
		kube_config_raw?: string
		hosted_system?: [...close({
			node_subnet_id?:        string
			system_node_subnet_id?: string
		})]

		// The version of Kubernetes used on the Managed Kubernetes Automatic Cluster.
		kubernetes_version?: string
		id?:                 string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Managed Kubernetes Automatic Cluster.
		name!: string
		kube_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]

		// Auto-generated Resource Group containing AKS Cluster resources.
		node_resource_group?: string

		// The ID of the Resource Group containing the resources for this Managed
		// Kubernetes Automatic Cluster.
		node_resource_group_id?: string
		kubelet_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]

		// The FQDN used by the Azure Portal for this Managed Kubernetes Automatic Cluster.
		portal_fully_qualified_domain_name?: string

		// The FQDN of this Managed Kubernetes Automatic Cluster when Private Link has
		// been enabled. This name is only resolvable inside the Virtual Network where
		// the Azure Kubernetes Service is located.
		private_fully_qualified_domain_name?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		private_cluster?: [...close({
			private_dns_zone_id?:                        string
			public_fully_qualified_domain_name_enabled?: bool
		})]
		service_mesh?: [...close({
			certificate_authority?: [...close({
				certificate_chain_object_name?: string
				certificate_object_name?:       string
				key_object_name?:               string
				key_vault_id?:                  string
				root_certificate_object_name?:  string
			})]
			external_ingress_gateway_enabled?: bool
			internal_ingress_gateway_enabled?: bool
			proxy_redirect_mechanism?:         string
			revisions?:                        [...string]
		})]
		web_app_routing_ingress?: [...close({
			default_nginx_controller?: string
			dns_zone_ids?:             [...string]
			istio_enabled?:            bool
			web_app_routing_identity?: [...close({
				client_id?:                 string
				object_id?:                 string
				user_assigned_identity_id?: string
			})]
		})]
	})

	#timeouts: close({read?: string})
}
