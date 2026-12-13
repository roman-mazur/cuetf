package data

azurerm_eventhub_sas: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventhub_sas")
	close({
		timeouts?: #timeouts

		// The connection string for the Event Hub to which this SAS applies.
		connection_string!: string

		// The expiration time and date of this SAS.
		expiry!: string
		id?:     string

		// The computed Event Hub Shared Access Signature (SAS).
		sas?: string
	})

	#timeouts: close({read?: string})
}
