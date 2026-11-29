package res

aws_route53domains_delegation_signer_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_route53domains_delegation_signer_record")
	close({
		signing_attributes?: matchN(1, [#signing_attributes, [...#signing_attributes]])
		timeouts?:           #timeouts
		dnssec_key_id?:      string
		domain_name!:        string
		id?:                 string
	})

	#signing_attributes: close({
		algorithm!:  number
		flags!:      number
		public_key!: string
	})

	#timeouts: close({
		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		create?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
		// applicable if changes are saved into state before the destroy operation
		// occurs.
		delete?: string
	})
}
