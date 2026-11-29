package res

import "list"

aws_eks_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_eks_cluster")
	close({
		access_config?:  matchN(1, [#access_config, list.MaxItems(1) & [...#access_config]])
		compute_config?: matchN(1, [#compute_config, list.MaxItems(1) & [...#compute_config]])
		control_plane_scaling_config?: matchN(1, [
			#control_plane_scaling_config,
			list.MaxItems(1) & [...#control_plane_scaling_config],
		])
		encryption_config?:      matchN(1, [#encryption_config, list.MaxItems(1) & [...#encryption_config]])
		kube_api_server_config?: matchN(1, [#kube_api_server_config, list.MaxItems(1) & [...#kube_api_server_config]])
		kube_controller_manager_config?: matchN(1, [
			#kube_controller_manager_config,
			list.MaxItems(1) & [...#kube_controller_manager_config],
		])
		kube_scheduler_config?: matchN(1, [#kube_scheduler_config, list.MaxItems(1) & [...#kube_scheduler_config]])
		kubernetes_network_config?: matchN(1, [
			#kubernetes_network_config,
			list.MaxItems(1) & [...#kubernetes_network_config],
		])
		outpost_config?:        matchN(1, [#outpost_config, list.MaxItems(1) & [...#outpost_config]])
		remote_network_config?: matchN(1, [#remote_network_config, list.MaxItems(1) & [...#remote_network_config]])
		storage_config?:        matchN(1, [#storage_config, list.MaxItems(1) & [...#storage_config]])
		timeouts?:              #timeouts
		upgrade_policy?:        matchN(1, [#upgrade_policy, list.MaxItems(1) & [...#upgrade_policy]])
		vpc_config!:            matchN(1, [#vpc_config, list.MaxItems(1) & list.MinItems(1) & [...#vpc_config]])
		zonal_shift_config?:    matchN(1, [#zonal_shift_config, list.MaxItems(1) & [...#zonal_shift_config]])
		arn?:                   string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                        string
		bootstrap_self_managed_addons?: bool
		certificate_authority?:         [...close({data?: string})]
		cluster_id?:                    string
		created_at?:                    string
		deletion_protection?:           bool
		enabled_cluster_log_types?:     [...string]
		endpoint?:                      string
		force_update_version?:          bool
		id?:                            string
		identity?:                      [...close({oidc?: [...close({issuer?: string})]})]
		name!:                          string
		platform_version?:              string
		role_arn!:                      string
		status?:                        string
		tags?: [string]:     string
		tags_all?: [string]: string
		version?: string
	})

	#access_config: close({
		authentication_mode?:                         string
		bootstrap_cluster_creator_admin_permissions?: bool
	})

	#compute_config: close({
		enabled?:       bool
		node_pools?:    [...string]
		node_role_arn?: string
	})

	#control_plane_scaling_config: close({tier?: string})

	#encryption_config: close({
		provider!: matchN(1, [
			_#defs."/$defs/encryption_config/$defs/provider",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/encryption_config/$defs/provider"],
		])
		resources!: [...string]
	})

	#kube_api_server_config: close({
		service_node_port_range?: matchN(1, [
			_#defs."/$defs/kube_api_server_config/$defs/service_node_port_range",
			list.MaxItems(1) & [..._#defs."/$defs/kube_api_server_config/$defs/service_node_port_range"],
		])
		event_ttl?: string
	})

	#kube_controller_manager_config: close({
		horizontal_pod_autoscaler_controller_config?: matchN(1, [
			_#defs."/$defs/kube_controller_manager_config/$defs/horizontal_pod_autoscaler_controller_config",
			list.MaxItems(1) & [
				..._#defs."/$defs/kube_controller_manager_config/$defs/horizontal_pod_autoscaler_controller_config"
			],
		])
		pod_gc_controller_config?: matchN(1, [
			_#defs."/$defs/kube_controller_manager_config/$defs/pod_gc_controller_config",
			list.MaxItems(1) & [..._#defs."/$defs/kube_controller_manager_config/$defs/pod_gc_controller_config"],
		])
	})

	#kube_scheduler_config: close({
		node_resources_fit?: matchN(1, [
			_#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit",
			list.MaxItems(1) & [..._#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit"],
		])
	})

	#kubernetes_network_config: close({
		elastic_load_balancing?: matchN(1, [
			_#defs."/$defs/kubernetes_network_config/$defs/elastic_load_balancing",
			list.MaxItems(1) & [..._#defs."/$defs/kubernetes_network_config/$defs/elastic_load_balancing"],
		])
		ip_family?:         string
		service_ipv4_cidr?: string
		service_ipv6_cidr?: string
	})

	#outpost_config: close({
		control_plane_placement?: matchN(1, [
			_#defs."/$defs/outpost_config/$defs/control_plane_placement",
			list.MaxItems(1) & [..._#defs."/$defs/outpost_config/$defs/control_plane_placement"],
		])
		etcd_placement?: matchN(1, [
			_#defs."/$defs/outpost_config/$defs/etcd_placement",
			list.MaxItems(1) & [..._#defs."/$defs/outpost_config/$defs/etcd_placement"],
		])
		control_plane_instance_type!: string
		etcd_instance_type?:          string
		outpost_arns!:                [...string]
	})

	#remote_network_config: close({
		remote_node_networks?: matchN(1, [
			_#defs."/$defs/remote_network_config/$defs/remote_node_networks",
			list.MaxItems(1) & [..._#defs."/$defs/remote_network_config/$defs/remote_node_networks"],
		])
		remote_pod_networks?: matchN(1, [
			_#defs."/$defs/remote_network_config/$defs/remote_pod_networks",
			list.MaxItems(1) & [..._#defs."/$defs/remote_network_config/$defs/remote_pod_networks"],
		])
	})

	#storage_config: close({
		block_storage?: matchN(1, [
			_#defs."/$defs/storage_config/$defs/block_storage",
			list.MaxItems(1) & [..._#defs."/$defs/storage_config/$defs/block_storage"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	#upgrade_policy: close({support_type?: string})

	#vpc_config: close({
		cluster_security_group_id?: string
		control_plane_egress_mode?: string
		endpoint_private_access?:   bool
		endpoint_public_access?:    bool
		public_access_cidrs?:       [...string]
		security_group_ids?:        [...string]
		subnet_ids!:                [...string]
		vpc_id?:                    string
	})

	#zonal_shift_config: close({enabled?: bool})

	_#defs: "/$defs/encryption_config/$defs/provider": close({key_arn!: string})

	_#defs: "/$defs/kube_api_server_config/$defs/service_node_port_range": close({
		max_port?: number
		min_port?: number
	})

	_#defs: "/$defs/kube_controller_manager_config/$defs/horizontal_pod_autoscaler_controller_config": close(
		{horizontal_pod_autoscaler_sync_period?: string},
	)

	_#defs: "/$defs/kube_controller_manager_config/$defs/pod_gc_controller_config": close(
		{terminated_pod_gc_threshold?: number},
	)

	_#defs: "/$defs/kube_scheduler_config/$defs/node_resources_fit": close({
		scoring_strategy?: matchN(1, [
			_#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy",
			list.MaxItems(1) & [
				..._#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy"
			],
		])
	})

	_#defs: "/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy": close({
		resource?: matchN(1, [
			_#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy/$defs/resource",
			[..._#defs."/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy/$defs/resource"],
		])
		type?: string
	})

	_#defs: "/$defs/kube_scheduler_config/$defs/node_resources_fit/$defs/scoring_strategy/$defs/resource": close({
		name?:   string
		weight?: number
	})

	_#defs: "/$defs/kubernetes_network_config/$defs/elastic_load_balancing": close({enabled?: bool})

	_#defs: "/$defs/outpost_config/$defs/control_plane_placement": close({
		group_name?:   string
		spread_level?: string
	})

	_#defs: "/$defs/outpost_config/$defs/etcd_placement": close({spread_level?: string})

	_#defs: "/$defs/remote_network_config/$defs/remote_node_networks": close({cidrs?: [...string]})

	_#defs: "/$defs/remote_network_config/$defs/remote_pod_networks": close({cidrs?: [...string]})

	_#defs: "/$defs/storage_config/$defs/block_storage": close({enabled?: bool})
}
