package res

import "list"

aws_datasync_location_fsx_ontap_file_system: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_datasync_location_fsx_ontap_file_system")
	close({
		protocol!: matchN(1, [#protocol, list.MaxItems(1) & list.MinItems(1) & [...#protocol]])
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                      string
		creation_time?:               string
		fsx_filesystem_arn?:          string
		id?:                          string
		security_group_arns!:         [...string]
		storage_virtual_machine_arn!: string
		subdirectory?:                string
		tags?: [string]:     string
		tags_all?: [string]: string
		uri?: string
	})

	#protocol: close({
		nfs?: matchN(1, [_#defs."/$defs/protocol/$defs/nfs", list.MaxItems(1) & [..._#defs."/$defs/protocol/$defs/nfs"]])
		smb?: matchN(1, [_#defs."/$defs/protocol/$defs/smb", list.MaxItems(1) & [..._#defs."/$defs/protocol/$defs/smb"]])
	})

	_#defs: "/$defs/protocol/$defs/nfs": close({
		mount_options!: matchN(1, [
			_#defs."/$defs/protocol/$defs/nfs/$defs/mount_options",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/protocol/$defs/nfs/$defs/mount_options"],
		])
	})

	_#defs: "/$defs/protocol/$defs/nfs/$defs/mount_options": close({version?: string})

	_#defs: "/$defs/protocol/$defs/smb": close({
		mount_options!: matchN(1, [
			_#defs."/$defs/protocol/$defs/smb/$defs/mount_options",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/protocol/$defs/smb/$defs/mount_options"],
		])
		domain?:   string
		password!: string
		user!:     string
	})

	_#defs: "/$defs/protocol/$defs/smb/$defs/mount_options": close({version?: string})
}
