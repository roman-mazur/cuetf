package res

azurerm_healthcare_medtech_service_fhir_destination: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_medtech_service_fhir_destination")
	close({
		timeouts?: #timeouts

		// The destination Fhir mappings of the Med Tech Service Fhir Destination.
		destination_fhir_mapping_json!: string

		// The destination fhir service ID of the Med Tech Service Fhir Destination.
		destination_fhir_service_id!: string

		// The destination identity resolution type where the Healthcare Med Tech
		// Service Fhir Destination should be created.
		destination_identity_resolution_type!: string
		id?:                                   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthcare Med Tech Service where the Healthcare Med Tech
		// Service Fhir Destination should exist.
		medtech_service_id!: string

		// The name of the Healthcare Med Tech Service Fhir Destination.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
