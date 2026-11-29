package res

import "list"

aws_ssm_patch_baseline: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_ssm_patch_baseline")
	close({
		approval_rule?:    matchN(1, [#approval_rule, [...#approval_rule]])
		global_filter?:    matchN(1, [#global_filter, list.MaxItems(4) & [...#global_filter]])
		source?:           matchN(1, [#source, list.MaxItems(20) & [...#source]])
		approved_patches?: [...string]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                                       string
		approved_patches_compliance_level?:            string
		approved_patches_enable_non_security?:         bool
		arn?:                                          string
		available_security_updates_compliance_status?: string
		description?:                                  string
		id?:                                           string
		json?:                                         string
		name!:                                         string
		operating_system?:                             string
		rejected_patches?:                             [...string]
		rejected_patches_action?:                      string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#approval_rule: close({
		patch_filter!: matchN(1, [
			_#defs."/$defs/approval_rule/$defs/patch_filter",
			list.MaxItems(10) & list.MinItems(1) & [..._#defs."/$defs/approval_rule/$defs/patch_filter"],
		])
		approve_after_days?:  number
		approve_until_date?:  string
		compliance_level?:    string
		enable_non_security?: bool
	})

	#global_filter: close({
		key!:    string
		values!: [...string]
	})

	#source: close({
		configuration!: string
		name!:          string
		products!:      [...string]
	})

	_#defs: "/$defs/approval_rule/$defs/patch_filter": close({
		key!:    string
		values!: [...string]
	})
}
