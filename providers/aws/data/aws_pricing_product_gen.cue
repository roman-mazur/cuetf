package data

import "list"

aws_pricing_product: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_pricing_product")
	close({
		filters!:      matchN(1, [#filters, list.MinItems(1) & [...#filters]])
		id?:           string
		result?:       string
		service_code!: string
	})

	#filters: close({
		field!: string
		value!: string
	})
}
