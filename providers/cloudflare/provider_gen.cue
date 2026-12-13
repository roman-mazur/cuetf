package cloudflare

provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/cloudflare/provider")
	close({
		// The API key for operations. Alternatively, can be configured using the
		// `CLOUDFLARE_API_KEY` environment variable. API keys are [now considered
		// legacy by
		// Cloudflare](https://developers.cloudflare.com/fundamentals/api/get-started/keys/#limitations),
		// API tokens should be used instead. Must provide only one of `api_key`,
		// `api_token`, `api_user_service_key`.
		api_key?: string

		// The API Token for operations. Alternatively, can be configured using the
		// `CLOUDFLARE_API_TOKEN` environment variable. Must provide only one of
		// `api_key`, `api_token`, `api_user_service_key`.
		api_token?: string

		// A special Cloudflare API key good for a restricted set of endpoints.
		// Alternatively, can be configured using the `CLOUDFLARE_API_USER_SERVICE_KEY`
		// environment variable. Must provide only one of `api_key`, `api_token`,
		// `api_user_service_key`.
		api_user_service_key?: string

		// Value to override the default HTTP client base URL. Alternatively, can be
		// configured using the `base_url` environment variable.
		base_url?: string

		// A registered Cloudflare email address. Alternatively, can be configured using
		// the `CLOUDFLARE_EMAIL` environment variable. Required when using `api_key`.
		// Conflicts with `api_token`.
		email?: string

		// Maximum retry delay in whole seconds. Defaults to 30. Must be at least
		// min_backoff. A `Retry-After` or `Retry-After-Ms` header from the API takes
		// precedence and is not capped. Alternatively, can be configured using the
		// `CLOUDFLARE_V5_MAX_BACKOFF` environment variable. Explicit configuration
		// takes precedence. Legacy v4 request-policy environment variables are
		// ignored.
		max_backoff?: number

		// Initial retry delay in whole seconds. Defaults to 1. The delay doubles on
		// each retry up to max_backoff, less up to a quarter of it as jitter. A
		// `Retry-After` or `Retry-After-Ms` header from the API takes precedence. Set
		// both min_backoff and max_backoff to 0 for immediate retries. Alternatively,
		// can be configured using the `CLOUDFLARE_V5_MIN_BACKOFF` environment
		// variable. Explicit configuration takes precedence. Legacy v4 request-policy
		// environment variables are ignored.
		min_backoff?: number

		// Maximum retries after the initial attempt (0 through 35) for connection
		// errors and 408, 409, 429 and 5xx responses. Defaults to 4. Set to 0 to turn
		// retries off. The upper bound prevents duration overflow in the current SDK's
		// connection-error backoff. Alternatively, can be configured using the
		// `CLOUDFLARE_V5_RETRIES` environment variable. Explicit configuration takes
		// precedence. Legacy v4 request-policy environment variables are ignored.
		retries?: number

		// Requests per second, shared by every resource, data source and retry in this
		// provider instance, with a burst of one. Defaults to 4, which matches the API
		// limit of 1200 requests per 5 minutes per user. Set to 0 to turn pacing off.
		// Alternatively, can be configured using the `CLOUDFLARE_V5_RPS` environment
		// variable. Explicit configuration takes precedence. Legacy v4 request-policy
		// environment variables are ignored.
		rps?: number

		// A value to append to the HTTP User Agent for all API calls. This value is not
		// something most users need to modify however, if you are using a non-standard
		// provider or operator configuration, this is recommended to assist in
		// uniquely identifying your traffic. **Setting this value will remove the
		// Terraform version from the HTTP User Agent string and may have unintended
		// consequences**. Alternatively, can be configured using the
		// `CLOUDFLARE_USER_AGENT_OPERATOR_SUFFIX` environment variable.
		user_agent_operator_suffix?: string
	})
}
