package res

import "list"

aws_fsx_openzfs_file_system: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_fsx_openzfs_file_system")
	close({
		disk_iops_configuration?: matchN(1, [#disk_iops_configuration, list.MaxItems(1) & [...#disk_iops_configuration]])
		read_cache_configuration?: matchN(1, [
			#read_cache_configuration,
			list.MaxItems(1) & [...#read_cache_configuration],
		])
		root_volume_configuration?: matchN(1, [
			#root_volume_configuration,
			list.MaxItems(1) & [...#root_volume_configuration],
		])
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                            string
		automatic_backup_retention_days?:   number
		backup_id?:                         string
		copy_tags_to_backups?:              bool
		copy_tags_to_volumes?:              bool
		daily_automatic_backup_start_time?: string
		delete_options?:                    [...string]
		deployment_type!:                   string
		dns_name?:                          string
		endpoint_ip_address?:               string
		endpoint_ip_address_range?:         string
		final_backup_tags?: [string]: string
		id?:                    string
		kms_key_id?:            string
		network_interface_ids?: [...string]
		network_type?:          string
		owner_id?:              string
		preferred_subnet_id?:   string
		root_volume_id?:        string
		route_table_ids?:       [...string]
		security_group_ids?:    [...string]
		skip_final_backup?:     bool
		storage_capacity?:      number
		storage_type?:          string
		subnet_ids!:            [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		throughput_capacity!:           number
		vpc_id?:                        string
		weekly_maintenance_start_time?: string
	})

	#disk_iops_configuration: close({
		iops?: number
		mode?: string
	})

	#read_cache_configuration: close({
		size?:        number
		sizing_mode?: string
	})

	#root_volume_configuration: close({
		nfs_exports?: matchN(1, [
			_#defs."/$defs/root_volume_configuration/$defs/nfs_exports",
			list.MaxItems(1) & [..._#defs."/$defs/root_volume_configuration/$defs/nfs_exports"],
		])
		user_and_group_quotas?: matchN(1, [
			_#defs."/$defs/root_volume_configuration/$defs/user_and_group_quotas",
			[..._#defs."/$defs/root_volume_configuration/$defs/user_and_group_quotas"],
		])
		copy_tags_to_snapshots?: bool
		data_compression_type?:  string
		read_only?:              bool
		record_size_kib?:        number
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	_#defs: "/$defs/root_volume_configuration/$defs/nfs_exports": close({
		client_configurations!: matchN(1, [
			_#defs."/$defs/root_volume_configuration/$defs/nfs_exports/$defs/client_configurations",
			list.MaxItems(25) & list.MinItems(1) & [
				..._#defs."/$defs/root_volume_configuration/$defs/nfs_exports/$defs/client_configurations"
			],
		])
	})

	_#defs: "/$defs/root_volume_configuration/$defs/nfs_exports/$defs/client_configurations": close({
		clients!: string
		options!: [...string]
	})

	_#defs: "/$defs/root_volume_configuration/$defs/user_and_group_quotas": close({
		id!:                         number
		storage_capacity_quota_gib!: number
		type!:                       string
	})
}
