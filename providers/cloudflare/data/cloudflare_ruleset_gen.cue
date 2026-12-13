package data

cloudflare_ruleset: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_ruleset")
	close({
		// The unique ID of the account.
		account_id?: string

		// An informative description of the ruleset.
		description?: string

		// The unique ID of the ruleset.
		id?: string

		// Whether to store the ruleset's rules in `rules`. Defaults to `true`. Set to
		// `false` when you only need the ruleset's other attributes, such as its ID. A
		// managed ruleset can have thousands of rules, which makes the state large and
		// plans slow.
		include_rules?: bool

		// The kind of the ruleset.
		// Available values: "managed", "custom", "root", "zone".
		kind?: string

		// The timestamp of when the ruleset was last modified.
		last_updated?: string

		// The human-readable name of the ruleset.
		name?: string

		// The phase of the ruleset.
		// Available values: "ddos_l4", "ddos_l7", "http_config_settings",
		// "http_custom_errors", "http_log_custom_fields", "http_ratelimit",
		// "http_request_cache_settings", "http_request_dynamic_redirect",
		// "http_request_firewall_custom", "http_request_firewall_managed",
		// "http_request_late_transform", "http_request_origin",
		// "http_request_redirect", "http_request_sanitize", "http_request_sbfm",
		// "http_request_transform", "http_response_cache_settings",
		// "http_response_compression", "http_response_firewall_managed",
		// "http_response_headers_transform", "magic_transit",
		// "magic_transit_ids_managed", "magic_transit_managed",
		// "magic_transit_ratelimit".
		phase?: string

		// The list of rules in the ruleset.
		rules?: matchN(1, [close({
			// The action to perform when the rule matches.
			// Available values: "block", "challenge", "compress_response", "ddos_dynamic",
			// "execute", "force_connection_close", "js_challenge", "log",
			// "log_custom_field", "managed_challenge", "redirect", "rewrite", "route",
			// "score", "serve_error", "set_cache_control", "set_cache_settings",
			// "set_cache_tags", "set_config", "skip".
			action?: string

			// The parameters configuring the rule's action.
			action_parameters?: close({
				// A list of additional ports that caching should be enabled on.
				additional_cacheable_ports?: [...number]

				// Custom order for compression algorithms.
				algorithms?: matchN(1, [close({
					// Name of the compression algorithm to enable.
					// Available values: "none", "auto", "default", "gzip", "brotli", "zstd".
					name?: string
				}), [...close({
					// Name of the compression algorithm to enable.
					// Available values: "none", "auto", "default", "gzip", "brotli", "zstd".
					name?: string
				})]])

				// The name of a custom asset to serve as the response.
				asset_name?: string

				// Which file extensions to minify automatically.
				autominify?: close({
					// Whether to minify CSS files.
					css?: bool

					// Whether to minify HTML files.
					html?: bool

					// Whether to minify JavaScript files.
					js?: bool
				})

				// Whether to enable Automatic HTTPS Rewrites.
				automatic_https_rewrites?: bool

				// How long client browsers should cache the response. Cloudflare cache purge
				// will not purge content cached on client browsers, so high browser TTLs may
				// lead to stale content.
				browser_ttl?: close({
					// The browser TTL (in seconds) if you choose the "override_origin" mode.
					default?: number

					// The browser TTL mode.
					// Available values: "respect_origin", "bypass_by_default", "override_origin", "bypass".
					mode?: string
				})

				// Whether to enable Browser Integrity Check (BIC).
				bic?: bool

				// Which components of the request are included in or excluded from the cache
				// key Cloudflare uses to store the response in cache.
				cache_key?: close({
					// Whether to separate cached content based on the visitor's device type.
					cache_by_device_type?: bool

					// Which components of the request are included or excluded from the cache key.
					custom_key?: close({
						// Which cookies to include in the cache key.
						cookie?: close({
							// A list of cookies to check for the presence of. The presence of these cookies
							// is included in the cache key.
							check_presence?: [...string]

							// A list of cookies to include in the cache key.
							include?: [...string]
						})

						// Which headers to include in the cache key.
						header?: close({
							// A list of headers to check for the presence of. The presence of these headers
							// is included in the cache key.
							check_presence?: [...string]

							// A mapping of header names to a list of values. If a header is present in the
							// request and contains any of the values provided, its value is included in
							// the cache key.
							contains?: [string]: [...string]

							// Whether to exclude the origin header in the cache key.
							exclude_origin?: bool

							// A list of headers to include in the cache key.
							include?: [...string]
						})

						// How to use the host in the cache key.
						host?: close({
							// Whether to use the resolved host in the cache key.
							resolved?: bool
						})

						// Which query string parameters to include in or exclude from the cache key.
						query_string?: close({
							// Which query string parameters to exclude from the cache key.
							exclude?: close({
								// Whether to exclude all query string parameters from the cache key.
								all?: bool

								// A list of query string parameters to exclude from the cache key.
								list?: [...string]
							})

							// Which query string parameters to include in the cache key.
							include?: close({
								// Whether to include all query string parameters in the cache key.
								all?: bool

								// A list of query string parameters to include in the cache key.
								list?: [...string]
							})
						})

						// How to use characteristics of the request user agent in the cache key.
						user?: close({
							// Whether to use the user agent's device type in the cache key.
							device_type?: bool

							// Whether to use the user agents's country in the cache key.
							geo?: bool

							// Whether to use the user agent's language in the cache key.
							lang?: bool
						})
					})

					// Whether to protect from web cache deception attacks, while allowing static assets to be cached.
					cache_deception_armor?: bool

					// Whether to treat requests with the same query parameters the same, regardless
					// of the order those query parameters are in.
					ignore_query_strings_order?: bool
				})

				// Whether the request's response from the origin is eligible for caching.
				// Caching itself will still depend on the cache control header and your other
				// caching configurations.
				cache?: bool

				// Settings to determine whether the request's response from origin is eligible
				// for Cache Reserve (requires a Cache Reserve add-on plan).
				cache_reserve?: close({
					// Whether Cache Reserve is enabled. If this is true and a request meets
					// eligibility criteria, Cloudflare will write the resource to Cache Reserve.
					eligible?: bool

					// The minimum file size eligible for storage in Cache Reserve.
					minimum_file_size?: number
				})

				// The response content.
				content?: string

				// The cookie fields to log.
				cookie_fields?: matchN(1, [close({
					// The name of the cookie.
					name?: string
				}), [...close({
					// The name of the cookie.
					name?: string
				})]])

				// Whether to enable content conversion (e.g., HTML to Markdown).
				content_converter?: bool

				// How long the Cloudflare edge network should cache the response.
				edge_ttl?: close({
					// The edge TTL (in seconds) if you choose the "override_origin" mode.
					default?: number

					// A list of TTLs to apply to specific status codes or status code ranges.
					status_code_ttl?: matchN(1, [close({
						// A single status code to apply the TTL to.
						status_code?: number

						// A range of status codes to apply the TTL to.
						status_code_range?: close({
							// The lower bound of the range.
							from?: number

							// The upper bound of the range.
							to?: number
						})

						// The time to cache the response for (in seconds). A value of 0 is equivalent
						// to setting the cache control header with the value "no-cache". A value of -1
						// is equivalent to setting the cache control header with the value of
						// "no-store".
						value?: number
					}), [...close({
						// A single status code to apply the TTL to.
						status_code?: number

						// A range of status codes to apply the TTL to.
						status_code_range?: close({
							// The lower bound of the range.
							from?: number

							// The upper bound of the range.
							to?: number
						})

						// The time to cache the response for (in seconds). A value of 0 is equivalent
						// to setting the cache control header with the value "no-cache". A value of -1
						// is equivalent to setting the cache control header with the value of
						// "no-store".
						value?: number
					})]])

					// The edge TTL mode.
					// Available values: "respect_origin", "bypass_by_default", "override_origin".
					mode?: string
				})

				// The content type header to set with the error response.
				// Available values: "application/json", "text/html", "text/plain", "text/xml".
				content_type?: string

				// A redirect based on a bulk list lookup.
				from_list?: close({
					// An expression that evaluates to the list lookup key.
					key?: string

					// The name of the list to match against.
					name?: string
				})

				// Whether to disable Cloudflare Apps.
				disable_apps?: bool

				// A redirect based on the request properties.
				from_value?: close({
					// Whether to keep the query string of the original request.
					preserve_query_string?: bool

					// A URL to redirect the request to.
					target_url?: close({
						// An expression that evaluates to a URL to redirect the request to.
						expression?: string

						// A URL to redirect the request to.
						value?: string
					})

					// The status code to use for the redirect.
					status_code?: number
				})

				// Whether to disable Real User Monitoring (RUM).
				disable_rum?: bool

				// A map of headers to rewrite.
				headers?: [string]: close({
					// An expression that evaluates to a value for the header.
					expression?: string

					// The operation to perform on the header.
					// Available values: "add", "set", "remove".
					operation?: string

					// A static value for the header.
					value?: string
				})

				// Whether to disable Zaraz.
				disable_zaraz?: bool

				// Set the immutable cache control directive.
				immutable?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Email Obfuscation.
				email_obfuscation?: bool

				// The configuration to use for matched data logging.
				matched_data?: close({
					// The public key to encrypt matched data logs with.
					public_key?: string
				})

				// An expression to generate cache tags for set_cache_tags action.
				expression?: string

				// Set the max-age cache control directive.
				max_age?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// Whether to enable Cloudflare Fonts.
				fonts?: bool

				// Set the must-revalidate cache control directive.
				must_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A value to rewrite the HTTP host header to.
				host_header?: string

				// Set the must-understand cache control directive.
				must_understand?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Hotlink Protection.
				hotlink_protection?: bool

				// Set the no-cache cache control directive.
				no_cache?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The qualifiers for the directive.
					qualifiers?: [...string]
				})

				// The ID of the ruleset to execute.
				id?: string

				// Set the no-store cache control directive.
				no_store?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A delta to change the score by, which can be either positive or negative.
				increment?: number

				// Set the no-transform cache control directive.
				no_transform?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Mirage.
				mirage?: bool

				// An origin to route to.
				origin?: close({
					// A resolved host to route to.
					host?: string

					// A destination port to route to.
					port?: number
				})

				// The operation to perform for set_cache_tags action.
				// Available values: "set", "add", "remove".
				operation?: string

				// Controls whether Cloudflare fetches a large asset from the origin as a series
				// of range requests instead of one whole-body request.
				origin_range_requests?: close({
					// Whether to use range requests. `default` is the behaviour the zone gets without this rule.
					// Available values: "on", "off", "default".
					mode?: string
				})

				// Whether to enable Opportunistic Encryption.
				opportunistic_encryption?: bool

				// A set of overrides to apply to the target ruleset.
				overrides?: close({
					// An action to override all rules with. This option has lower precedence than
					// rule and category overrides.
					action?: string

					// A list of category-level overrides. This option has the second-highest
					// precedence after rule-level overrides.
					categories?: matchN(1, [close({
						// The action to override rules in the category with.
						action?: string

						// The name of the category to override.
						category?: string

						// Whether to enable execution of rules in the category.
						enabled?: bool

						// The sensitivity level to use for rules in the category. This option is only
						// applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					}), [...close({
						// The action to override rules in the category with.
						action?: string

						// The name of the category to override.
						category?: string

						// Whether to enable execution of rules in the category.
						enabled?: bool

						// The sensitivity level to use for rules in the category. This option is only
						// applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					})]])

					// Whether to enable execution of all rules. This option has lower precedence
					// than rule and category overrides.
					enabled?: bool

					// A list of rule-level overrides. This option has the highest precedence.
					rules?: matchN(1, [close({
						// The action to override the rule with.
						action?: string

						// Whether to enable execution of the rule.
						enabled?: bool

						// The ID of the rule to override.
						id?: string

						// The score threshold to use for the rule.
						score_threshold?: number

						// The sensitivity level to use for the rule. This option is only applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					}), [...close({
						// The action to override the rule with.
						action?: string

						// Whether to enable execution of the rule.
						enabled?: bool

						// The ID of the rule to override.
						id?: string

						// The score threshold to use for the rule.
						score_threshold?: number

						// The sensitivity level to use for the rule. This option is only applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					})]])

					// A sensitivity level to set for all rules. This option has lower precedence
					// than rule and category overrides and is only applicable for DDoS phases.
					// Available values: "default", "medium", "low", "eoff".
					sensitivity_level?: string
				})

				// Whether Cloudflare will aim to strictly adhere to RFC 7234.
				origin_cache_control?: bool

				// Set the private cache control directive.
				private?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The qualifiers for the directive.
					qualifiers?: [...string]
				})

				// Whether to generate Cloudflare error pages for issues from the origin server.
				origin_error_page_passthru?: bool

				// Set the proxy-revalidate cache control directive.
				proxy_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A list of phases to skip the execution of. This option is incompatible with the rulesets option.
				// Available values: "ddos_l4", "ddos_l7", "http_config_settings",
				// "http_custom_errors", "http_log_custom_fields", "http_ratelimit",
				// "http_request_cache_settings", "http_request_dynamic_redirect",
				// "http_request_firewall_custom", "http_request_firewall_managed",
				// "http_request_late_transform", "http_request_origin",
				// "http_request_redirect", "http_request_sanitize", "http_request_sbfm",
				// "http_request_transform", "http_response_cache_settings",
				// "http_response_compression", "http_response_firewall_managed",
				// "http_response_headers_transform", "magic_transit",
				// "magic_transit_ids_managed", "magic_transit_managed",
				// "magic_transit_ratelimit".
				phases?: [...string]

				// Set the public cache control directive.
				public?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// The Polish level to configure.
				// Available values: "off", "lossless", "lossy", "webp".
				polish?: string

				// The raw response fields to log.
				raw_response_fields?: matchN(1, [close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				}), [...close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				})]])

				// A list of legacy security products to skip the execution of.
				// Available values: "bic", "hot", "rateLimit", "securityLevel", "uaBlock", "waf", "zoneLockdown".
				products?: [...string]

				// The raw request fields to log.
				request_fields?: matchN(1, [close({
					// The name of the header.
					name?: string
				}), [...close({
					// The name of the header.
					name?: string
				})]])

				// A timeout value between two successive read operations to use for your origin
				// server. Historically, the timeout value between two read options from
				// Cloudflare to an origin server is 100 seconds. If you are attempting to
				// reduce HTTP 524 errors because of timeouts from an origin server, try
				// increasing this timeout value.
				read_timeout?: number

				// The response to show when the block is applied.
				response?: close({
					// The content to return.
					content?: string

					// The type of the content to return.
					content_type?: string

					// The status code to return.
					status_code?: number
				})

				// Whether to redirect verified AI training crawlers to canonical URLs.
				redirects_for_ai_training?: bool

				// The transformed response fields to log.
				response_fields?: matchN(1, [close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				}), [...close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				})]])

				// The request body buffering mode to configure.
				// Available values: "none", "standard", "full".
				request_body_buffering?: string

				// Set the s-maxage cache control directive.
				s_maxage?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// Whether Cloudflare should respect strong ETag (entity tag) headers. If false,
				// Cloudflare converts strong ETag headers to weak ETag headers.
				respect_strong_etags?: bool

				// When to serve stale content from cache.
				serve_stale?: close({
					// Whether Cloudflare should disable serving stale content while getting the
					// latest content from the origin.
					disable_stale_while_updating?: bool
				})

				// The response body buffering mode to configure.
				// Available values: "none", "standard".
				response_body_buffering?: string

				// A Server Name Indication (SNI) override.
				sni?: close({
					// A value to override the SNI to.
					value?: string
				})

				// Whether to enable Rocket Loader.
				rocket_loader?: bool

				// Set the stale-if-error cache control directive.
				stale_if_error?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// A mapping of ruleset IDs to a list of rule IDs in that ruleset to skip the
				// execution of. This option is incompatible with the ruleset option.
				rules?: [string]: [...string]

				// Set the stale-while-revalidate cache control directive.
				stale_while_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// A ruleset to skip the execution of. This option is incompatible with the rulesets option.
				// Available values: "current".
				ruleset?: string

				// The transformed request fields to log.
				transformed_request_fields?: matchN(1, [close({
					// The name of the header.
					name?: string
				}), [...close({
					// The name of the header.
					name?: string
				})]])

				// A list of ruleset IDs to skip the execution of. This option is incompatible
				// with the ruleset and phases options.
				rulesets?: [...string]

				// A URI rewrite.
				uri?: close({
					// Whether to propagate the rewritten URI to origin.
					origin?: bool

					// A URI path rewrite.
					path?: close({
						// An expression that evaluates to a value to rewrite the URI path to.
						expression?: string

						// A value to rewrite the URI path to.
						value?: string
					})

					// A URI query rewrite.
					query?: close({
						// An expression that evaluates to a value to rewrite the URI query to.
						expression?: string

						// A value to rewrite the URI query to.
						value?: string
					})
				})

				// The Security Level to configure.
				// Available values: "off", "essentially_off", "low", "medium", "high", "under_attack".
				security_level?: string

				// Controls how cached responses vary based on request headers. `default` is
				// required and applies to any Vary response header that does not have a
				// per-header override.
				vary?: close({
					// Controls how response Vary headers without a per-header override contribute to the cache key.
					default?: close({
						// How the header value is treated when building the cache key.
						// Available values: "bypass", "passthrough", "normalize".
						action?: string
					})

					// A mapping of lowercase request header names to their vary configuration.
					headers?: [string]: close({
						// How the header value is treated when building the cache key.
						// Available values: "bypass", "passthrough", "normalize".
						action?: string

						// The set of languages to normalize against. Only valid for the `accept-language` header.
						languages?: [...string]

						// The set of media types to normalize against. Only valid for the `accept` header.
						media_types?: [...string]
					})
				})

				// Whether to enable Server-Side Excludes.
				server_side_excludes?: bool

				// The SSL level to configure.
				// Available values: "off", "flexible", "full", "strict", "origin_pull".
				ssl?: string

				// The status code to use for the error.
				status_code?: number

				// Whether to strip the ETag header from the response.
				strip_etags?: bool

				// Whether to strip the Last-Modified header from the response.
				strip_last_modified?: bool

				// Whether to strip the Set-Cookie header from the response.
				strip_set_cookie?: bool

				// Whether to enable Signed Exchanges (SXG).
				sxg?: bool

				// The cache tag values for set_cache_tags action.
				values?: [...string]

				// Whether to serve the WebMCP bridge script, which exposes the page's tools to browser AI agents.
				webmcp_enabled?: bool

				// Bundled WebMCP tool packs to activate for matching requests. An empty list
				// disables all packs. Omitting this parameter leaves the pack selection
				// unchanged. Does not enable the WebMCP bridge itself.
				webmcp_packs?: [...string]
			})

			// The categories of the rule.
			categories?: [...string]

			// Configuration for exposed credential checking.
			exposed_credential_check?: close({
				// An expression that selects the password used in the credentials check.
				password_expression?: string

				// An expression that selects the user ID used in the credentials check.
				username_expression?: string
			})

			// An informative description of the rule.
			description?: string

			// An object configuring the rule's logging behavior.
			logging?: close({
				// Whether to generate a log when the rule matches.
				enabled?: bool
			})

			// Whether the rule should be executed.
			enabled?: bool

			// An object configuring the rule's rate limit behavior.
			ratelimit?: close({
				// Characteristics of the request on which the rate limit counter will be incremented.
				characteristics?: [...string]

				// An expression that defines when the rate limit counter should be incremented.
				// It defaults to the same as the rule's expression.
				counting_expression?: string

				// Period of time in seconds after which the action will be disabled following its first execution.
				mitigation_timeout?: number

				// Period in seconds over which the counter is being incremented.
				period?: number

				// The threshold of requests per period after which the action will be executed for the first time.
				requests_per_period?: number

				// Whether counting is only performed when an origin is reached.
				requests_to_origin?: bool

				// The score threshold per period for which the action will be executed the first time.
				score_per_period?: number

				// A response header name provided by the origin, which contains the score to
				// increment rate limit counter with.
				score_response_header_name?: string
			})

			// The expression defining which traffic will match the rule.
			expression?: string

			// The unique ID of the rule.
			id?: string

			// The reference of the rule (the rule's ID by default).
			ref?: string
		}), [...close({
			// The action to perform when the rule matches.
			// Available values: "block", "challenge", "compress_response", "ddos_dynamic",
			// "execute", "force_connection_close", "js_challenge", "log",
			// "log_custom_field", "managed_challenge", "redirect", "rewrite", "route",
			// "score", "serve_error", "set_cache_control", "set_cache_settings",
			// "set_cache_tags", "set_config", "skip".
			action?: string

			// The parameters configuring the rule's action.
			action_parameters?: close({
				// A list of additional ports that caching should be enabled on.
				additional_cacheable_ports?: [...number]

				// Custom order for compression algorithms.
				algorithms?: matchN(1, [close({
					// Name of the compression algorithm to enable.
					// Available values: "none", "auto", "default", "gzip", "brotli", "zstd".
					name?: string
				}), [...close({
					// Name of the compression algorithm to enable.
					// Available values: "none", "auto", "default", "gzip", "brotli", "zstd".
					name?: string
				})]])

				// The name of a custom asset to serve as the response.
				asset_name?: string

				// Which file extensions to minify automatically.
				autominify?: close({
					// Whether to minify CSS files.
					css?: bool

					// Whether to minify HTML files.
					html?: bool

					// Whether to minify JavaScript files.
					js?: bool
				})

				// Whether to enable Automatic HTTPS Rewrites.
				automatic_https_rewrites?: bool

				// How long client browsers should cache the response. Cloudflare cache purge
				// will not purge content cached on client browsers, so high browser TTLs may
				// lead to stale content.
				browser_ttl?: close({
					// The browser TTL (in seconds) if you choose the "override_origin" mode.
					default?: number

					// The browser TTL mode.
					// Available values: "respect_origin", "bypass_by_default", "override_origin", "bypass".
					mode?: string
				})

				// Whether to enable Browser Integrity Check (BIC).
				bic?: bool

				// Which components of the request are included in or excluded from the cache
				// key Cloudflare uses to store the response in cache.
				cache_key?: close({
					// Whether to separate cached content based on the visitor's device type.
					cache_by_device_type?: bool

					// Which components of the request are included or excluded from the cache key.
					custom_key?: close({
						// Which cookies to include in the cache key.
						cookie?: close({
							// A list of cookies to check for the presence of. The presence of these cookies
							// is included in the cache key.
							check_presence?: [...string]

							// A list of cookies to include in the cache key.
							include?: [...string]
						})

						// Which headers to include in the cache key.
						header?: close({
							// A list of headers to check for the presence of. The presence of these headers
							// is included in the cache key.
							check_presence?: [...string]

							// A mapping of header names to a list of values. If a header is present in the
							// request and contains any of the values provided, its value is included in
							// the cache key.
							contains?: [string]: [...string]

							// Whether to exclude the origin header in the cache key.
							exclude_origin?: bool

							// A list of headers to include in the cache key.
							include?: [...string]
						})

						// How to use the host in the cache key.
						host?: close({
							// Whether to use the resolved host in the cache key.
							resolved?: bool
						})

						// Which query string parameters to include in or exclude from the cache key.
						query_string?: close({
							// Which query string parameters to exclude from the cache key.
							exclude?: close({
								// Whether to exclude all query string parameters from the cache key.
								all?: bool

								// A list of query string parameters to exclude from the cache key.
								list?: [...string]
							})

							// Which query string parameters to include in the cache key.
							include?: close({
								// Whether to include all query string parameters in the cache key.
								all?: bool

								// A list of query string parameters to include in the cache key.
								list?: [...string]
							})
						})

						// How to use characteristics of the request user agent in the cache key.
						user?: close({
							// Whether to use the user agent's device type in the cache key.
							device_type?: bool

							// Whether to use the user agents's country in the cache key.
							geo?: bool

							// Whether to use the user agent's language in the cache key.
							lang?: bool
						})
					})

					// Whether to protect from web cache deception attacks, while allowing static assets to be cached.
					cache_deception_armor?: bool

					// Whether to treat requests with the same query parameters the same, regardless
					// of the order those query parameters are in.
					ignore_query_strings_order?: bool
				})

				// Whether the request's response from the origin is eligible for caching.
				// Caching itself will still depend on the cache control header and your other
				// caching configurations.
				cache?: bool

				// Settings to determine whether the request's response from origin is eligible
				// for Cache Reserve (requires a Cache Reserve add-on plan).
				cache_reserve?: close({
					// Whether Cache Reserve is enabled. If this is true and a request meets
					// eligibility criteria, Cloudflare will write the resource to Cache Reserve.
					eligible?: bool

					// The minimum file size eligible for storage in Cache Reserve.
					minimum_file_size?: number
				})

				// The response content.
				content?: string

				// The cookie fields to log.
				cookie_fields?: matchN(1, [close({
					// The name of the cookie.
					name?: string
				}), [...close({
					// The name of the cookie.
					name?: string
				})]])

				// Whether to enable content conversion (e.g., HTML to Markdown).
				content_converter?: bool

				// How long the Cloudflare edge network should cache the response.
				edge_ttl?: close({
					// The edge TTL (in seconds) if you choose the "override_origin" mode.
					default?: number

					// A list of TTLs to apply to specific status codes or status code ranges.
					status_code_ttl?: matchN(1, [close({
						// A single status code to apply the TTL to.
						status_code?: number

						// A range of status codes to apply the TTL to.
						status_code_range?: close({
							// The lower bound of the range.
							from?: number

							// The upper bound of the range.
							to?: number
						})

						// The time to cache the response for (in seconds). A value of 0 is equivalent
						// to setting the cache control header with the value "no-cache". A value of -1
						// is equivalent to setting the cache control header with the value of
						// "no-store".
						value?: number
					}), [...close({
						// A single status code to apply the TTL to.
						status_code?: number

						// A range of status codes to apply the TTL to.
						status_code_range?: close({
							// The lower bound of the range.
							from?: number

							// The upper bound of the range.
							to?: number
						})

						// The time to cache the response for (in seconds). A value of 0 is equivalent
						// to setting the cache control header with the value "no-cache". A value of -1
						// is equivalent to setting the cache control header with the value of
						// "no-store".
						value?: number
					})]])

					// The edge TTL mode.
					// Available values: "respect_origin", "bypass_by_default", "override_origin".
					mode?: string
				})

				// The content type header to set with the error response.
				// Available values: "application/json", "text/html", "text/plain", "text/xml".
				content_type?: string

				// A redirect based on a bulk list lookup.
				from_list?: close({
					// An expression that evaluates to the list lookup key.
					key?: string

					// The name of the list to match against.
					name?: string
				})

				// Whether to disable Cloudflare Apps.
				disable_apps?: bool

				// A redirect based on the request properties.
				from_value?: close({
					// Whether to keep the query string of the original request.
					preserve_query_string?: bool

					// A URL to redirect the request to.
					target_url?: close({
						// An expression that evaluates to a URL to redirect the request to.
						expression?: string

						// A URL to redirect the request to.
						value?: string
					})

					// The status code to use for the redirect.
					status_code?: number
				})

				// Whether to disable Real User Monitoring (RUM).
				disable_rum?: bool

				// A map of headers to rewrite.
				headers?: [string]: close({
					// An expression that evaluates to a value for the header.
					expression?: string

					// The operation to perform on the header.
					// Available values: "add", "set", "remove".
					operation?: string

					// A static value for the header.
					value?: string
				})

				// Whether to disable Zaraz.
				disable_zaraz?: bool

				// Set the immutable cache control directive.
				immutable?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Email Obfuscation.
				email_obfuscation?: bool

				// The configuration to use for matched data logging.
				matched_data?: close({
					// The public key to encrypt matched data logs with.
					public_key?: string
				})

				// An expression to generate cache tags for set_cache_tags action.
				expression?: string

				// Set the max-age cache control directive.
				max_age?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// Whether to enable Cloudflare Fonts.
				fonts?: bool

				// Set the must-revalidate cache control directive.
				must_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A value to rewrite the HTTP host header to.
				host_header?: string

				// Set the must-understand cache control directive.
				must_understand?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Hotlink Protection.
				hotlink_protection?: bool

				// Set the no-cache cache control directive.
				no_cache?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The qualifiers for the directive.
					qualifiers?: [...string]
				})

				// The ID of the ruleset to execute.
				id?: string

				// Set the no-store cache control directive.
				no_store?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A delta to change the score by, which can be either positive or negative.
				increment?: number

				// Set the no-transform cache control directive.
				no_transform?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// Whether to enable Mirage.
				mirage?: bool

				// An origin to route to.
				origin?: close({
					// A resolved host to route to.
					host?: string

					// A destination port to route to.
					port?: number
				})

				// The operation to perform for set_cache_tags action.
				// Available values: "set", "add", "remove".
				operation?: string

				// Controls whether Cloudflare fetches a large asset from the origin as a series
				// of range requests instead of one whole-body request.
				origin_range_requests?: close({
					// Whether to use range requests. `default` is the behaviour the zone gets without this rule.
					// Available values: "on", "off", "default".
					mode?: string
				})

				// Whether to enable Opportunistic Encryption.
				opportunistic_encryption?: bool

				// A set of overrides to apply to the target ruleset.
				overrides?: close({
					// An action to override all rules with. This option has lower precedence than
					// rule and category overrides.
					action?: string

					// A list of category-level overrides. This option has the second-highest
					// precedence after rule-level overrides.
					categories?: matchN(1, [close({
						// The action to override rules in the category with.
						action?: string

						// The name of the category to override.
						category?: string

						// Whether to enable execution of rules in the category.
						enabled?: bool

						// The sensitivity level to use for rules in the category. This option is only
						// applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					}), [...close({
						// The action to override rules in the category with.
						action?: string

						// The name of the category to override.
						category?: string

						// Whether to enable execution of rules in the category.
						enabled?: bool

						// The sensitivity level to use for rules in the category. This option is only
						// applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					})]])

					// Whether to enable execution of all rules. This option has lower precedence
					// than rule and category overrides.
					enabled?: bool

					// A list of rule-level overrides. This option has the highest precedence.
					rules?: matchN(1, [close({
						// The action to override the rule with.
						action?: string

						// Whether to enable execution of the rule.
						enabled?: bool

						// The ID of the rule to override.
						id?: string

						// The score threshold to use for the rule.
						score_threshold?: number

						// The sensitivity level to use for the rule. This option is only applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					}), [...close({
						// The action to override the rule with.
						action?: string

						// Whether to enable execution of the rule.
						enabled?: bool

						// The ID of the rule to override.
						id?: string

						// The score threshold to use for the rule.
						score_threshold?: number

						// The sensitivity level to use for the rule. This option is only applicable for DDoS phases.
						// Available values: "default", "medium", "low", "eoff".
						sensitivity_level?: string
					})]])

					// A sensitivity level to set for all rules. This option has lower precedence
					// than rule and category overrides and is only applicable for DDoS phases.
					// Available values: "default", "medium", "low", "eoff".
					sensitivity_level?: string
				})

				// Whether Cloudflare will aim to strictly adhere to RFC 7234.
				origin_cache_control?: bool

				// Set the private cache control directive.
				private?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The qualifiers for the directive.
					qualifiers?: [...string]
				})

				// Whether to generate Cloudflare error pages for issues from the origin server.
				origin_error_page_passthru?: bool

				// Set the proxy-revalidate cache control directive.
				proxy_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// A list of phases to skip the execution of. This option is incompatible with the rulesets option.
				// Available values: "ddos_l4", "ddos_l7", "http_config_settings",
				// "http_custom_errors", "http_log_custom_fields", "http_ratelimit",
				// "http_request_cache_settings", "http_request_dynamic_redirect",
				// "http_request_firewall_custom", "http_request_firewall_managed",
				// "http_request_late_transform", "http_request_origin",
				// "http_request_redirect", "http_request_sanitize", "http_request_sbfm",
				// "http_request_transform", "http_response_cache_settings",
				// "http_response_compression", "http_response_firewall_managed",
				// "http_response_headers_transform", "magic_transit",
				// "magic_transit_ids_managed", "magic_transit_managed",
				// "magic_transit_ratelimit".
				phases?: [...string]

				// Set the public cache control directive.
				public?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string
				})

				// The Polish level to configure.
				// Available values: "off", "lossless", "lossy", "webp".
				polish?: string

				// The raw response fields to log.
				raw_response_fields?: matchN(1, [close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				}), [...close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				})]])

				// A list of legacy security products to skip the execution of.
				// Available values: "bic", "hot", "rateLimit", "securityLevel", "uaBlock", "waf", "zoneLockdown".
				products?: [...string]

				// The raw request fields to log.
				request_fields?: matchN(1, [close({
					// The name of the header.
					name?: string
				}), [...close({
					// The name of the header.
					name?: string
				})]])

				// A timeout value between two successive read operations to use for your origin
				// server. Historically, the timeout value between two read options from
				// Cloudflare to an origin server is 100 seconds. If you are attempting to
				// reduce HTTP 524 errors because of timeouts from an origin server, try
				// increasing this timeout value.
				read_timeout?: number

				// The response to show when the block is applied.
				response?: close({
					// The content to return.
					content?: string

					// The type of the content to return.
					content_type?: string

					// The status code to return.
					status_code?: number
				})

				// Whether to redirect verified AI training crawlers to canonical URLs.
				redirects_for_ai_training?: bool

				// The transformed response fields to log.
				response_fields?: matchN(1, [close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				}), [...close({
					// The name of the response header.
					name?: string

					// Whether to log duplicate values of the same header.
					preserve_duplicates?: bool
				})]])

				// The request body buffering mode to configure.
				// Available values: "none", "standard", "full".
				request_body_buffering?: string

				// Set the s-maxage cache control directive.
				s_maxage?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// Whether Cloudflare should respect strong ETag (entity tag) headers. If false,
				// Cloudflare converts strong ETag headers to weak ETag headers.
				respect_strong_etags?: bool

				// When to serve stale content from cache.
				serve_stale?: close({
					// Whether Cloudflare should disable serving stale content while getting the
					// latest content from the origin.
					disable_stale_while_updating?: bool
				})

				// The response body buffering mode to configure.
				// Available values: "none", "standard".
				response_body_buffering?: string

				// A Server Name Indication (SNI) override.
				sni?: close({
					// A value to override the SNI to.
					value?: string
				})

				// Whether to enable Rocket Loader.
				rocket_loader?: bool

				// Set the stale-if-error cache control directive.
				stale_if_error?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// A mapping of ruleset IDs to a list of rule IDs in that ruleset to skip the
				// execution of. This option is incompatible with the ruleset option.
				rules?: [string]: [...string]

				// Set the stale-while-revalidate cache control directive.
				stale_while_revalidate?: close({
					// Whether to apply the directive only to Cloudflare's cache.
					cloudflare_only?: bool

					// The operation to perform.
					// Available values: "set", "remove".
					operation?: string

					// The value for the directive in seconds.
					value?: number
				})

				// A ruleset to skip the execution of. This option is incompatible with the rulesets option.
				// Available values: "current".
				ruleset?: string

				// The transformed request fields to log.
				transformed_request_fields?: matchN(1, [close({
					// The name of the header.
					name?: string
				}), [...close({
					// The name of the header.
					name?: string
				})]])

				// A list of ruleset IDs to skip the execution of. This option is incompatible
				// with the ruleset and phases options.
				rulesets?: [...string]

				// A URI rewrite.
				uri?: close({
					// Whether to propagate the rewritten URI to origin.
					origin?: bool

					// A URI path rewrite.
					path?: close({
						// An expression that evaluates to a value to rewrite the URI path to.
						expression?: string

						// A value to rewrite the URI path to.
						value?: string
					})

					// A URI query rewrite.
					query?: close({
						// An expression that evaluates to a value to rewrite the URI query to.
						expression?: string

						// A value to rewrite the URI query to.
						value?: string
					})
				})

				// The Security Level to configure.
				// Available values: "off", "essentially_off", "low", "medium", "high", "under_attack".
				security_level?: string

				// Controls how cached responses vary based on request headers. `default` is
				// required and applies to any Vary response header that does not have a
				// per-header override.
				vary?: close({
					// Controls how response Vary headers without a per-header override contribute to the cache key.
					default?: close({
						// How the header value is treated when building the cache key.
						// Available values: "bypass", "passthrough", "normalize".
						action?: string
					})

					// A mapping of lowercase request header names to their vary configuration.
					headers?: [string]: close({
						// How the header value is treated when building the cache key.
						// Available values: "bypass", "passthrough", "normalize".
						action?: string

						// The set of languages to normalize against. Only valid for the `accept-language` header.
						languages?: [...string]

						// The set of media types to normalize against. Only valid for the `accept` header.
						media_types?: [...string]
					})
				})

				// Whether to enable Server-Side Excludes.
				server_side_excludes?: bool

				// The SSL level to configure.
				// Available values: "off", "flexible", "full", "strict", "origin_pull".
				ssl?: string

				// The status code to use for the error.
				status_code?: number

				// Whether to strip the ETag header from the response.
				strip_etags?: bool

				// Whether to strip the Last-Modified header from the response.
				strip_last_modified?: bool

				// Whether to strip the Set-Cookie header from the response.
				strip_set_cookie?: bool

				// Whether to enable Signed Exchanges (SXG).
				sxg?: bool

				// The cache tag values for set_cache_tags action.
				values?: [...string]

				// Whether to serve the WebMCP bridge script, which exposes the page's tools to browser AI agents.
				webmcp_enabled?: bool

				// Bundled WebMCP tool packs to activate for matching requests. An empty list
				// disables all packs. Omitting this parameter leaves the pack selection
				// unchanged. Does not enable the WebMCP bridge itself.
				webmcp_packs?: [...string]
			})

			// The categories of the rule.
			categories?: [...string]

			// Configuration for exposed credential checking.
			exposed_credential_check?: close({
				// An expression that selects the password used in the credentials check.
				password_expression?: string

				// An expression that selects the user ID used in the credentials check.
				username_expression?: string
			})

			// An informative description of the rule.
			description?: string

			// An object configuring the rule's logging behavior.
			logging?: close({
				// Whether to generate a log when the rule matches.
				enabled?: bool
			})

			// Whether the rule should be executed.
			enabled?: bool

			// An object configuring the rule's rate limit behavior.
			ratelimit?: close({
				// Characteristics of the request on which the rate limit counter will be incremented.
				characteristics?: [...string]

				// An expression that defines when the rate limit counter should be incremented.
				// It defaults to the same as the rule's expression.
				counting_expression?: string

				// Period of time in seconds after which the action will be disabled following its first execution.
				mitigation_timeout?: number

				// Period in seconds over which the counter is being incremented.
				period?: number

				// The threshold of requests per period after which the action will be executed for the first time.
				requests_per_period?: number

				// Whether counting is only performed when an origin is reached.
				requests_to_origin?: bool

				// The score threshold per period for which the action will be executed the first time.
				score_per_period?: number

				// A response header name provided by the origin, which contains the score to
				// increment rate limit counter with.
				score_response_header_name?: string
			})

			// The expression defining which traffic will match the rule.
			expression?: string

			// The unique ID of the rule.
			id?: string

			// The reference of the rule (the rule's ID by default).
			ref?: string
		})]])

		// The version of the ruleset.
		version?: string

		// The unique ID of the zone.
		zone_id?: string
	})
}
