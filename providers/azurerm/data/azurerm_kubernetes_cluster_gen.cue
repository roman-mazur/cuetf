package data

azurerm_kubernetes_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kubernetes_cluster")
	close({
		timeouts?:            #timeouts
		aci_connector_linux?: [...close({subnet_name?: string})]

		// The IP ranges to whitelist for incoming traffic to the primaries.
		api_server_authorized_ip_ranges?: [...string]
		agent_pool_profile?: [...close({
			auto_scaling_enabled?: bool
			count?:                number
			max_count?:            number
			max_pods?:             number
			min_count?:            number
			name?:                 string
			node_labels?: [string]: string
			node_public_ip_enabled?:   bool
			node_public_ip_prefix_id?: string
			node_taints?:              [...string]
			orchestrator_version?:     string
			os_disk_size_gb?:          number
			os_type?:                  string
			tags?: [string]: string
			type?: string
			upgrade_settings?: [...close({
				drain_timeout_in_minutes?:      number
				max_surge?:                     string
				max_unavailable?:               string
				node_soak_duration_in_minutes?: number
				undrainable_node_behavior?:     string
			})]
			vm_size?:        string
			vnet_subnet_id?: string
			zones?:          [...string]
		})]

		// Whether Azure Policy is enabled on this managed Kubernetes Cluster.
		azure_policy_enabled?: bool

		// Contains the current version of Kubernetes running on the Cluster.
		current_kubernetes_version?: string
		azure_active_directory_role_based_access_control?: [...close({
			admin_group_object_ids?: [...string]
			azure_rbac_enabled?:     bool
			tenant_id?:              string
		})]

		// The ID of the Disk Encryption Set used for the Nodes and Volumes.
		disk_encryption_set_id?: string

		// The DNS Prefix of the managed Kubernetes cluster.
		dns_prefix?: string
		bootstrap_profile?: [...close({
			artifact_source?:       string
			container_registry_id?: string
		})]

		// The FQDN of the Azure Kubernetes Managed Cluster.
		fqdn?: string

		// Whether HTTP Application Routing is enabled for this managed Kubernetes Cluster.
		http_application_routing_enabled?: bool

		// The Zone Name of the HTTP Application Routing.
		http_application_routing_zone_name?: string

		// This is only available when Role Based Access Control with Azure Active
		// Directory is enabled and local accounts are not disabled.
		kube_admin_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]

		// Raw Kubernetes config for the admin account to be used by
		// [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other
		// compatible tools. This is only available when Role Based Access Control with
		// Azure Active Directory is enabled and local accounts are not disabled.
		kube_admin_config_raw?: string

		// Base64 encoded Kubernetes configuration.
		kube_config_raw?: string

		// The version of Kubernetes used on the managed Kubernetes Cluster.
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

		// The name of the managed Kubernetes Cluster.
		name!: string
		ingress_application_gateway?: [...close({
			effective_gateway_id?: string
			gateway_id?:           string
			gateway_name?:         string
			ingress_application_gateway_identity?: [...close({
				client_id?:                 string
				object_id?:                 string
				user_assigned_identity_id?: string
			})]
			subnet_cidr?: string
			subnet_id?:   string
		})]

		// Auto-generated Resource Group containing AKS Cluster resources.
		node_resource_group?: string
		key_management_service?: [...close({
			key_vault_key_id?:         string
			key_vault_network_access?: string
		})]

		// The ID of the Resource Group containing the resources for this Managed Kubernetes Cluster.
		node_resource_group_id?: string
		key_vault_secrets_provider?: [...close({
			secret_identity?: [...close({
				client_id?:                 string
				object_id?:                 string
				user_assigned_identity_id?: string
			})]
			secret_rotation_enabled?:  bool
			secret_rotation_interval?: string
		})]

		// Whether the OIDC feature is enabled or disabled.
		oidc_issuer_enabled?: bool

		// The OIDC issuer URL that is associated with the cluster.
		oidc_issuer_url?: string

		// Whether Open Service Mesh is enabled for this managed Kubernetes Cluster.
		open_service_mesh_enabled?: bool
		kube_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]

		// If the cluster has the Kubernetes API only exposed on internal IP addresses.
		private_cluster_enabled?: bool

		// The FQDN of this Kubernetes Cluster when Private Link has been enabled. This
		// name is only resolvable inside the Virtual Network where the Azure
		// Kubernetes Service is located.
		private_fqdn?: string
		kubelet_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Whether Role Based Access Control is enabled for this managed Kubernetes Cluster.
		role_based_access_control_enabled?: bool
		linux_profile?: [...close({
			admin_username?: string
			ssh_key?:        [...close({key_data?: string})]
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		microsoft_defender?: [...close({log_analytics_workspace_id?: string})]
		network_profile?: [...close({
			dns_service_ip?:     string
			docker_bridge_cidr?: string
			load_balancer_sku?:  string
			network_plugin?:     string
			network_policy?:     string
			outbound_type?:      string
			pod_cidr?:           string
			service_cidr?:       string
		})]
		oms_agent?: [...close({
			log_analytics_workspace_id?:      string
			msi_auth_for_monitoring_enabled?: bool
			oms_agent_identity?: [...close({
				client_id?:                 string
				object_id?:                 string
				user_assigned_identity_id?: string
			})]
			retina_flow_logs_enabled?: bool
		})]
		service_mesh_profile?: [...close({
			certificate_authority?: [...close({
				cert_chain_object_name?: string
				cert_object_name?:       string
				key_object_name?:        string
				key_vault_id?:           string
				root_cert_object_name?:  string
			})]
			external_ingress_gateway_enabled?: bool
			internal_ingress_gateway_enabled?: bool
			mode?:                             string
			revisions?:                        [...string]
		})]
		service_principal?: [...close({client_id?: string})]
		storage_profile?: [...close({
			blob_driver_enabled?:         bool
			disk_driver_enabled?:         bool
			file_driver_enabled?:         bool
			snapshot_controller_enabled?: bool
		})]
		windows_profile?: [...close({admin_username?: string})]
	})

	#timeouts: close({read?: string})
}
