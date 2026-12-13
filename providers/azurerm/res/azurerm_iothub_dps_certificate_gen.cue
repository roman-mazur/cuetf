package res

azurerm_iothub_dps_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_dps_certificate")
	close({
		timeouts?: #timeouts

		// The Base-64 representation of the X509 leaf certificate .cer file or just a .pem file content.
		certificate_content!: string
		id?:                  string

		// The name of the IoT Device Provisioning Service that this certificate will be attached to.
		iot_dps_name!: string

		// Whether the certificate is created in verified state.
		is_verified?: bool

		// The name of the Iot Device Provisioning Service Certificate resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
