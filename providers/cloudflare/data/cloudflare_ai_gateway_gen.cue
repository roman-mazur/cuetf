package data

cloudflare_ai_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_ai_gateway")
	close({
		account_id?: string

		// Require authentication for gateway access. New gateways must have
		// authentication enabled. Once enabled, authentication cannot be disabled.
		authentication?: bool

		// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
		byok_only?:                  bool
		cache_invalidate_on_update?: bool
		cache_ttl?:                  number
		collect_logs?:               bool
		created_at?:                 string
		dlp?: close({
			// Available values: "BLOCK", "FLAG".
			action?: string
			policies?: matchN(1, [close({
				// Available values: "FLAG", "BLOCK".
				action?:   string
				check?:    [...string]
				enabled?:  bool
				id?:       string
				profiles?: [...string]
			}), [...close({
				// Available values: "FLAG", "BLOCK".
				action?:   string
				check?:    [...string]
				enabled?:  bool
				id?:       string
				profiles?: [...string]
			})]])
			enabled?:  bool
			profiles?: [...string]
		})

		// FedRAMP compliance level: fedramp-medium or fedramp-high.
		// Available values: "fedramp-medium", "fedramp-high".
		fedramp_level?: string

		// FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but
		// allows fallback. "require" strictly filters.
		// Available values: "prefer", "require".
		fedramp_mode?: string
		filter?: close({
			// Search by id
			search?: string
		})
		guardrails?: close({
			prompt?: close({
				// Available values: "FLAG", "BLOCK".
				p1?: string

				// Available values: "FLAG", "BLOCK".
				s1?: string

				// Available values: "FLAG", "BLOCK".
				s10?: string

				// Available values: "FLAG", "BLOCK".
				s11?: string

				// Available values: "FLAG", "BLOCK".
				s12?: string

				// Available values: "FLAG", "BLOCK".
				s13?: string

				// Available values: "FLAG", "BLOCK".
				s14?: string

				// Available values: "FLAG", "BLOCK".
				s2?: string

				// Available values: "FLAG", "BLOCK".
				s3?: string

				// Available values: "FLAG", "BLOCK".
				s4?: string

				// Available values: "FLAG", "BLOCK".
				s5?: string

				// Available values: "FLAG", "BLOCK".
				s6?: string

				// Available values: "FLAG", "BLOCK".
				s7?: string

				// Available values: "FLAG", "BLOCK".
				s8?: string

				// Available values: "FLAG", "BLOCK".
				s9?: string
			})
			response?: close({
				// Available values: "FLAG", "BLOCK".
				p1?: string

				// Available values: "FLAG", "BLOCK".
				s1?: string

				// Available values: "FLAG", "BLOCK".
				s10?: string

				// Available values: "FLAG", "BLOCK".
				s11?: string

				// Available values: "FLAG", "BLOCK".
				s12?: string

				// Available values: "FLAG", "BLOCK".
				s13?: string

				// Available values: "FLAG", "BLOCK".
				s14?: string

				// Available values: "FLAG", "BLOCK".
				s2?: string

				// Available values: "FLAG", "BLOCK".
				s3?: string

				// Available values: "FLAG", "BLOCK".
				s4?: string

				// Available values: "FLAG", "BLOCK".
				s5?: string

				// Available values: "FLAG", "BLOCK".
				s6?: string

				// Available values: "FLAG", "BLOCK".
				s7?: string

				// Available values: "FLAG", "BLOCK".
				s8?: string

				// Available values: "FLAG", "BLOCK".
				s9?: string
			})
		})

		// Unique identifier of the AI Gateway within the account.
		id?: string

		// Identifier of the AI Gateway that never changes and is never reused, even
		// after the gateway is deleted. Accepted in place of the gateway ID in any
		// gateway path.
		internal_id?:        string
		is_default?:         bool
		log_classification?: bool
		log_management?:     number

		// Available values: "STOP_INSERTING", "DELETE_OLDEST".
		log_management_strategy?: string
		logpush?:                 bool
		logpush_public_key?:      string
		modified_at?:             string

		// Lets requests to a model use every provider that serves it. When off, a model
		// uses only the providers it launched with, so a provider added later receives
		// none of its traffic. A request that names providers (the
		// cf-aig-allowed-providers header or routing.allowedProviders) can still use
		// any of them. Model aliases (custom/) are not restricted.
		multiprovider_enabled?: bool
		otel?: matchN(1, [close({
			authorization?: string

			// Available values: "json", "protobuf".
			content_type?: string
			headers?: [string]: string
			url?: string
		}), [...close({
			authorization?: string

			// Available values: "json", "protobuf".
			content_type?: string
			headers?: [string]: string
			url?: string
		})]])
		rate_limiting_interval?: number
		rate_limiting_limit?:    number

		// Available values: "fixed", "sliding".
		rate_limiting_technique?: string

		// Backoff strategy for retry delays
		// Available values: "constant", "linear", "exponential".
		retry_backoff?: string

		// Delay between retry attempts in milliseconds (0-60000)
		retry_delay?: number

		// Maximum number of retry attempts for failed requests (1-5)
		retry_max_attempts?: number
		spend_limits?: close({
			enabled?: bool
			rules?: matchN(1, [close({
				ai_gateway_provider?: close({
					// Available values: "filter".
					mode?:   string
					values?: [...string]
				})
				enabled?: bool

				// Available values: "cost".
				limit_type?: string
				metadata?: [string]: close({
					// Available values: "partition", "filter".
					mode?:   string
					values?: [...string]
				})
				id?: string

				// Available values: "fixed", "sliding".
				technique?: string
				model?: close({
					// Available values: "filter".
					mode?:   string
					values?: [...string]
				})
				limit?:  number
				window?: number
			}), [...close({
				ai_gateway_provider?: close({
					// Available values: "filter".
					mode?:   string
					values?: [...string]
				})
				enabled?: bool

				// Available values: "cost".
				limit_type?: string
				metadata?: [string]: close({
					// Available values: "partition", "filter".
					mode?:   string
					values?: [...string]
				})
				id?: string

				// Available values: "fixed", "sliding".
				technique?: string
				model?: close({
					// Available values: "filter".
					mode?:   string
					values?: [...string]
				})
				limit?:  number
				window?: number
			})]])
		})

		// Secrets Store used by this gateway. Omit on update to keep the current store.
		// Cannot be cleared while stored keys or secret references depend on it.
		store_id?: string
		stripe?: close({
			authorization?: string
			usage_events?:  matchN(1, [close({payload?: string}), [...close({payload?: string})]])
		})

		// Controls how Workers AI inference calls routed through this gateway are
		// billed. 'postpaid' bills the account directly through Workers AI; 'unified'
		// deducts credits via AI Gateway using neuron-based pricing and delegates
		// billing to AI Gateway.
		// Available values: "postpaid", "unified".
		workers_ai_billing_mode?: string
		zdr?:                     bool
	})
}
