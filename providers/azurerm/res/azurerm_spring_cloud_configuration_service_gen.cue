package res

azurerm_spring_cloud_configuration_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_configuration_service")
	close({
		repository?: matchN(1, [#repository, [...#repository]])
		timeouts?:   #timeouts

		// The generation of the Spring Cloud Configuration Service.
		generation?: string
		id?:         string

		// The name which should be used for this Spring Cloud Configuration Service.
		name!: string

		// How often to check repository updates. Minimum value is 0.
		refresh_interval_in_seconds?: number

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string
	})

	#repository: close({
		// The ID of the Certificate Authority used when retrieving the Git Repository via HTTPS.
		ca_certificate_id?: string

		// The SSH public key of git repository.
		host_key?: string

		// The SSH key algorithm of git repository.
		host_key_algorithm?: string

		// The label of the repository.
		label!: string

		// The name which should be used for this repository.
		name!: string

		// The password of git repository basic auth.
		password?: string

		// The collection of patterns of the repository.
		patterns!: [...string]

		// The SSH private key of git repository.
		private_key?: string

		// A list of search paths of the repository.
		search_paths?: [...string]

		// Whether to enable the strict host key checking.
		strict_host_key_checking?: bool

		// The URI of the repository.
		uri!: string

		// The username of git repository basic auth.
		username?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
