package res

import "list"

azurerm_api_management_api_operation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_operation")
	close({
		request?:             matchN(1, [#request, list.MaxItems(1) & [...#request]])
		response?:            matchN(1, [#response, [...#response]])
		template_parameter?:  matchN(1, [#template_parameter, [...#template_parameter]])
		timeouts?:            #timeouts
		api_management_name!: string

		// The name of the API within the API Management Service where this API Operation should be created.
		api_name!: string

		// A description for this API Operation, which may include HTML formatting tags.
		description?: string

		// The Display Name for this API Management Operation.
		display_name!: string

		// The HTTP Method used for this API Management Operation, like `GET`, `DELETE`,
		// `PUT` or `POST` - but not limited to these values.
		method!: string
		id?:     string

		// A unique identifier for this API Operation.
		operation_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The relative URL Template identifying the target resource for this operation,
		// which may include parameters.
		url_template!: string
	})

	#request: close({
		header?: matchN(1, [_#defs."/$defs/request/$defs/header", [..._#defs."/$defs/request/$defs/header"]])
		query_parameter?: matchN(1, [
			_#defs."/$defs/request/$defs/query_parameter",
			[..._#defs."/$defs/request/$defs/query_parameter"],
		])
		representation?: matchN(1, [
			_#defs."/$defs/request/$defs/representation",
			[..._#defs."/$defs/request/$defs/representation"],
		])

		// A description of the HTTP Request, which may include HTML tags.
		description?: string
	})

	#response: close({
		header?: matchN(1, [_#defs."/$defs/response/$defs/header", [..._#defs."/$defs/response/$defs/header"]])
		representation?: matchN(1, [
			_#defs."/$defs/response/$defs/representation",
			[..._#defs."/$defs/response/$defs/representation"],
		])

		// A description of the HTTP Response, which may include HTML tags.
		description?: string

		// The HTTP Status Code.
		status_code!: number
	})

	#template_parameter: close({
		example?: matchN(1, [
			_#defs."/$defs/template_parameter/$defs/example",
			[..._#defs."/$defs/template_parameter/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/request/$defs/header": close({
		example?: matchN(1, [
			_#defs."/$defs/request/$defs/header/$defs/example",
			[..._#defs."/$defs/request/$defs/header/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	_#defs: "/$defs/request/$defs/header/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/request/$defs/query_parameter": close({
		example?: matchN(1, [
			_#defs."/$defs/request/$defs/query_parameter/$defs/example",
			[..._#defs."/$defs/request/$defs/query_parameter/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	_#defs: "/$defs/request/$defs/query_parameter/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/request/$defs/representation": close({
		example?: matchN(1, [
			_#defs."/$defs/request/$defs/representation/$defs/example",
			[..._#defs."/$defs/request/$defs/representation/$defs/example"],
		])
		form_parameter?: matchN(1, [
			_#defs."/$defs/request/$defs/representation/$defs/form_parameter",
			[..._#defs."/$defs/request/$defs/representation/$defs/form_parameter"],
		])

		// The Content Type of this representation, such as `application/json`.
		content_type!: string

		// The ID of an API Management Schema which represents this Response.
		schema_id?: string

		// The Type Name defined by the Schema.
		type_name?: string
	})

	_#defs: "/$defs/request/$defs/representation/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/request/$defs/representation/$defs/form_parameter": close({
		example?: matchN(1, [
			_#defs."/$defs/request/$defs/representation/$defs/form_parameter/$defs/example",
			[..._#defs."/$defs/request/$defs/representation/$defs/form_parameter/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	_#defs: "/$defs/request/$defs/representation/$defs/form_parameter/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/response/$defs/header": close({
		example?: matchN(1, [
			_#defs."/$defs/response/$defs/header/$defs/example",
			[..._#defs."/$defs/response/$defs/header/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	_#defs: "/$defs/response/$defs/header/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/response/$defs/representation": close({
		example?: matchN(1, [
			_#defs."/$defs/response/$defs/representation/$defs/example",
			[..._#defs."/$defs/response/$defs/representation/$defs/example"],
		])
		form_parameter?: matchN(1, [
			_#defs."/$defs/response/$defs/representation/$defs/form_parameter",
			[..._#defs."/$defs/response/$defs/representation/$defs/form_parameter"],
		])

		// The Content Type of this representation, such as `application/json`.
		content_type!: string

		// The ID of an API Management Schema which represents this Response.
		schema_id?: string

		// The Type Name defined by the Schema.
		type_name?: string
	})

	_#defs: "/$defs/response/$defs/representation/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/response/$defs/representation/$defs/form_parameter": close({
		example?: matchN(1, [
			_#defs."/$defs/response/$defs/representation/$defs/form_parameter/$defs/example",
			[..._#defs."/$defs/response/$defs/representation/$defs/form_parameter/$defs/example"],
		])
		default_value?: string

		// The name of the Schema.
		schema_id?:   string
		description?: string

		// The type name defined by the Schema.
		type_name?: string
		name!:      string
		required!:  bool
		type!:      string
		values?:    [...string]
	})

	_#defs: "/$defs/response/$defs/representation/$defs/form_parameter/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})

	_#defs: "/$defs/template_parameter/$defs/example": close({
		// A long description for this example.
		description?: string

		// A URL that points to the literal example.
		external_value?: string

		// The name of this example.
		name!: string

		// A short description for this example.
		summary?: string

		// The example of the representation.
		value?: string
	})
}
