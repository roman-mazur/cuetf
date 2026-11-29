package res

import "list"

aws_codebuild_webhook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_codebuild_webhook")
	close({
		filter_group?: matchN(1, [#filter_group, [...#filter_group]])
		pull_request_build_policy?: matchN(1, [
			#pull_request_build_policy,
			list.MaxItems(1) & [...#pull_request_build_policy],
		])
		scope_configuration?: matchN(1, [#scope_configuration, list.MaxItems(1) & [...#scope_configuration]])
		branch_filter?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		build_type?:      string
		id?:              string
		manual_creation?: bool
		payload_url?:     string
		project_name!:    string
		secret?:          string
		url?:             string
	})

	#filter_group: close({
		filter?: matchN(1, [_#defs."/$defs/filter_group/$defs/filter", [..._#defs."/$defs/filter_group/$defs/filter"]])
	})

	#pull_request_build_policy: close({
		approver_roles?:            [...string]
		requires_comment_approval!: string
	})

	#scope_configuration: close({
		domain?: string
		name!:   string
		scope!:  string
	})

	_#defs: "/$defs/filter_group/$defs/filter": close({
		exclude_matched_pattern?: bool
		pattern!:                 string
		type!:                    string
	})
}
