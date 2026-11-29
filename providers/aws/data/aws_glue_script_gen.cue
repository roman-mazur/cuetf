package data

import "list"

aws_glue_script: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_glue_script")
	close({
		dag_edge!: matchN(1, [#dag_edge, list.MinItems(1) & [...#dag_edge]])
		dag_node!: matchN(1, [#dag_node, list.MinItems(1) & [...#dag_node]])
		id?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		language?:      string
		python_script?: string
		scala_code?:    string
	})

	#dag_edge: close({
		source!:           string
		target!:           string
		target_parameter?: string
	})

	#dag_node: close({
		args!: matchN(1, [
			_#defs."/$defs/dag_node/$defs/args",
			list.MinItems(1) & [..._#defs."/$defs/dag_node/$defs/args"],
		])
		id!:          string
		line_number?: number
		node_type!:   string
	})

	_#defs: "/$defs/dag_node/$defs/args": close({
		name!:  string
		param?: bool
		value!: string
	})
}
