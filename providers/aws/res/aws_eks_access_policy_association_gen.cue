package res

import "list"

aws_eks_access_policy_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_eks_access_policy_association")
	close({
		access_scope!:  matchN(1, [#access_scope, list.MaxItems(1) & list.MinItems(1) & [...#access_scope]])
		timeouts?:      #timeouts
		associated_at?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		cluster_name!:  string
		id?:            string
		modified_at?:   string
		policy_arn!:    string
		principal_arn!: string
	})

	#access_scope: close({
		namespaces?: [...string]
		type!:       string
	})

	#timeouts: close({
		create?: string
		delete?: string
	})
}
