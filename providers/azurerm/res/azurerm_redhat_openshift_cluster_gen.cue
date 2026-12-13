package res

import "list"

azurerm_redhat_openshift_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redhat_openshift_cluster")
	close({
		api_server_profile!: matchN(1, [
			#api_server_profile,
			list.MaxItems(1) & list.MinItems(1) & [...#api_server_profile],
		])
		cluster_profile!: matchN(1, [#cluster_profile, list.MaxItems(1) & list.MinItems(1) & [...#cluster_profile]])
		identity?:        matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ingress_profile!: matchN(1, [#ingress_profile, list.MaxItems(1) & list.MinItems(1) & [...#ingress_profile]])
		main_profile!:    matchN(1, [#main_profile, list.MaxItems(1) & list.MinItems(1) & [...#main_profile]])
		network_profile!: matchN(1, [#network_profile, list.MaxItems(1) & list.MinItems(1) & [...#network_profile]])
		platform_workload_identity_profile?: matchN(1, [
			#platform_workload_identity_profile,
			list.MaxItems(1) & [...#platform_workload_identity_profile],
		])
		service_principal?: matchN(1, [#service_principal, list.MaxItems(1) & [...#service_principal]])
		timeouts?:          #timeouts
		worker_profile!:    matchN(1, [#worker_profile, list.MaxItems(1) & list.MinItems(1) & [...#worker_profile]])

		// The console URL of the Azure Red Hat OpenShift Cluster.
		console_url?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Azure Red Hat OpenShift Cluster to create.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#api_server_profile: close({
		// The IP Address the API Server Profile is associated with.
		ip_address?: string

		// The URL the API Server Profile is associated with.
		url?: string

		// Cluster API server visibility.
		visibility!: string
	})

	#cluster_profile: close({
		// The custom domain for the cluster. For more info, see [Prepare a custom
		// domain for your
		// cluster](https://learn.microsoft.com/azure/openshift/tutorial-create-cluster#prepare-a-custom-domain-for-your-cluster-optional).
		domain!: string

		// Whether Federal Information Processing Standard (FIPS) validated cryptographic modules are used.
		fips_enabled?: bool

		// The name of a Resource Group which will be created to host VMs of Azure Red
		// Hat OpenShift Cluster. The value cannot contain uppercase characters.
		managed_resource_group_name?: string

		// The Red Hat pull secret for the cluster. For more info, see [Get a Red Hat
		// pull
		// secret](https://learn.microsoft.com/azure/openshift/tutorial-create-cluster#get-a-red-hat-pull-secret-optional).
		pull_secret?: string

		// The Resource Group that the cluster profile is attached to.
		resource_group_id?: string

		// The version of the OpenShift cluster. Available versions can be found with
		// the Azure CLI command `az aro get-versions --location <region>`.
		version!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to the cluster. Exactly
		// one cluster identity is required for now.
		identity_ids!: [...string]

		// The type of Managed Service Identity assigned to the cluster.
		type!: string
	})

	#ingress_profile: close({
		// The IP Address the Ingress Profile is associated with.
		ip_address?: string

		// The name of the Ingress Profile.
		name?: string

		// Cluster Ingress visibility.
		visibility!: string
	})

	#main_profile: close({
		// The resource ID of an associated Disk Encryption Set.
		disk_encryption_set_id?: string

		// Whether main Virtual Machines are encrypted at host.
		encryption_at_host_enabled?: bool

		// The ID of the subnet where main nodes will be hosted.
		subnet_id!: string

		// The size of the Virtual Machines for the main nodes.
		vm_size!: string
	})

	#network_profile: close({
		load_balancer_profile?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/load_balancer_profile",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/load_balancer_profile"],
		])

		// The outbound (egress) routing method.
		outbound_type?: string

		// The CIDR to use for pod IP addresses.
		pod_cidr!: string

		// Whether a preconfigured Network Security Group is being used on the subnets.
		preconfigured_network_security_group_enabled?: bool

		// The network range used by the OpenShift service.
		service_cidr!: string
	})

	#platform_workload_identity_profile: close({
		platform_workload_identity!: matchN(1, [
			_#defs."/$defs/platform_workload_identity_profile/$defs/platform_workload_identity",
			list.MinItems(1) & [..._#defs."/$defs/platform_workload_identity_profile/$defs/platform_workload_identity"],
		])

		// The target OpenShift version (`x.y.z`) the platform workload identities
		// should satisfy. Once set, this value cannot be cleared.
		upgradeable_to?: string
	})

	#service_principal: close({
		// The Client ID for the Service Principal.
		client_id!: string

		// The Client Secret for the Service Principal.
		client_secret!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#worker_profile: close({
		// The resource ID of an associated Disk Encryption Set.
		disk_encryption_set_id?: string

		// The internal OS disk size of the worker Virtual Machines in GB.
		disk_size_gb!: number

		// Whether worker Virtual Machines are encrypted at host.
		encryption_at_host_enabled?: bool

		// The initial number of worker nodes which should exist in the cluster.
		node_count!: number

		// The ID of the subnet where worker nodes will be hosted.
		subnet_id!: string

		// The size of the Virtual Machines for the worker nodes.
		vm_size!: string
	})

	_#defs: "/$defs/network_profile/$defs/load_balancer_profile": close({
		// The list of effective outbound IP resource IDs of the cluster's public load balancer.
		effective_outbound_ips?: [...string]

		// The desired number of managed outbound public IP addresses created and
		// assigned to the cluster's outbound load balancer.
		managed_outbound_ip_count!: number
	})

	_#defs: "/$defs/platform_workload_identity_profile/$defs/platform_workload_identity": close({
		// The client ID of the User Assigned Managed Identity assigned to the operator.
		client_id?: string

		// The resource ID of the User Assigned Managed Identity to assign to the operator.
		identity_id!: string

		// The name of the platform workload identity operator.
		name!: string

		// The object (principal) ID of the User Assigned Managed Identity assigned to the operator.
		object_id?: string
	})
}
