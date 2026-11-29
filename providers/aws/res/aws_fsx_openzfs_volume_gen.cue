package res

import "list"

aws_fsx_openzfs_volume: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_fsx_openzfs_volume")
	close({
		nfs_exports?:           matchN(1, [#nfs_exports, list.MaxItems(1) & [...#nfs_exports]])
		origin_snapshot?:       matchN(1, [#origin_snapshot, list.MaxItems(1) & [...#origin_snapshot]])
		timeouts?:              #timeouts
		user_and_group_quotas?: matchN(1, [#user_and_group_quotas, [...#user_and_group_quotas]])
		arn?:                   string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                           string
		copy_tags_to_snapshots?:           bool
		data_compression_type?:            string
		delete_volume_options?:            [...string]
		id?:                               string
		name!:                             string
		parent_volume_id!:                 string
		read_only?:                        bool
		record_size_kib?:                  number
		storage_capacity_quota_gib?:       number
		storage_capacity_reservation_gib?: number
		tags?: [string]:     string
		tags_all?: [string]: string
		volume_type?: string
	})

	#nfs_exports: close({
		client_configurations!: matchN(1, [
			_#defs."/$defs/nfs_exports/$defs/client_configurations",
			list.MaxItems(25) & list.MinItems(1) & [..._#defs."/$defs/nfs_exports/$defs/client_configurations"],
		])
	})

	#origin_snapshot: close({
		copy_strategy!: string
		snapshot_arn!:  string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	#user_and_group_quotas: close({
		id!:                         number
		storage_capacity_quota_gib!: number
		type!:                       string
	})

	_#defs: "/$defs/nfs_exports/$defs/client_configurations": close({
		clients!: string
		options!: [...string]
	})
}
