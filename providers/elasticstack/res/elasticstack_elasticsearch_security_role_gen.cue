package res

elasticstack_elasticsearch_security_role: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_elasticsearch_security_role")
	close({
		applications?:             matchN(1, [#applications, [...#applications]])
		elasticsearch_connection?: matchN(1, [#elasticsearch_connection, [...#elasticsearch_connection]])
		indices?:                  matchN(1, [#indices, [...#indices]])
		remote_indices?:           matchN(1, [#remote_indices, [...#remote_indices]])

		// A list of cluster privileges. These privileges define the cluster level
		// actions that users with this role are able to execute.
		cluster?: [...string]
		timeouts?: close({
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

			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours). Read operations occur during any refresh or
			// planning operation when refresh is enabled.
			read?: string

			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours).
			update?: string
		})

		// The description of the role.
		description?: string

		// An object defining global privileges.
		global?: string

		// Internal identifier of the resource
		id?: string

		// Optional meta-data.
		metadata?: string

		// The name of the role.
		name!: string

		// A list of users that the owners of this role can impersonate.
		run_as?: [...string]
	})

	#applications: close({
		// The name of the application to which this entry applies.
		application!: string

		// A list of strings, where each element is the name of an application privilege or action.
		privileges!: [...string]

		// A list resources to which the privileges are applied.
		resources!: [...string]
	})

	#elasticsearch_connection: close({
		// API Key to use for authentication to Elasticsearch
		api_key?: string

		// Bearer Token to use for authentication to Elasticsearch
		bearer_token?: string

		// PEM-encoded custom Certificate Authority certificate
		ca_data?: string

		// Path to a custom Certificate Authority certificate
		ca_file?: string

		// SHA-256 hex fingerprint (64 hexadecimal characters, no colons or separators)
		// of the server TLS certificate used to pin the connection instead of a full
		// CA chain
		ca_fingerprint?: string

		// PEM encoded certificate for client auth
		cert_data?: string

		// Path to a file containing the PEM encoded certificate for client auth
		cert_file?: string

		// A list of endpoints where the terraform provider will point to, this must
		// include the http(s) schema and port number.
		endpoints?: [...string]

		// ES Client Authentication field to be used with the JWT token
		es_client_authentication?: string

		// A list of headers to be sent with each request to Elasticsearch.
		headers?: [string]: string

		// Disable TLS certificate validation
		insecure?: bool

		// PEM encoded private key for client auth
		key_data?: string

		// Path to a file containing the PEM encoded private key for client auth
		key_file?: string

		// Password to use for API authentication to Elasticsearch.
		password?: string

		// Username to use for API authentication to Elasticsearch.
		username?: string
	})

	#indices: close({
		field_security?: _#defs."/$defs/indices/$defs/field_security"

		// Include matching restricted indices in names parameter. Usage is strongly
		// discouraged as it can grant unrestricted operations on critical data, make
		// the entire system unstable or leak sensitive information.
		allow_restricted_indices?: bool

		// A list of indices (or index name patterns) to which the permissions in this entry apply.
		names!: [...string]

		// The index level privileges that the owners of the role have on the specified indices.
		privileges!: [...string]

		// A search query that defines the documents the owners of the role have read access to.
		query?: string
	})

	#remote_indices: close({
		field_security?: _#defs."/$defs/remote_indices/$defs/field_security"

		// Include matching restricted indices in names parameter. Usage is strongly
		// discouraged as it can grant unrestricted operations on critical data, make
		// the entire system unstable or leak sensitive information.
		allow_restricted_indices?: bool

		// A list of cluster aliases to which the permissions in this entry apply.
		clusters!: [...string]

		// A list of indices (or index name patterns) to which the permissions in this entry apply.
		names!: [...string]

		// The index level privileges that the owners of the role have on the specified indices.
		privileges!: [...string]

		// A search query that defines the documents the owners of the role have read access to.
		query?: string
	})

	_#defs: "/$defs/indices/$defs/field_security": close({
		// List of the fields to which the grants will not be applied.
		except?: [...string]

		// List of the fields to grant the access to.
		grant?: [...string]
	})

	_#defs: "/$defs/remote_indices/$defs/field_security": close({
		// List of the fields to which the grants will not be applied.
		except?: [...string]

		// List of the fields to grant the access to.
		grant?: [...string]
	})
}
