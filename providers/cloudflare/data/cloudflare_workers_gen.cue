package data

cloudflare_workers: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_workers")
	close({
		// Identifier.
		account_id?: string

		// Max items to fetch, default: 1000
		max_items?: number

		// Sort direction.
		// Available values: "asc", "desc".
		order?: string

		// Property to sort results by.
		// Available values: "deployed_on", "updated_on", "created_on", "name".
		order_by?: string

		// The items returned by the data source
		result?: matchN(1, [close({
			// When the Worker was created.
			created_on?: string

			// Observability settings for the Worker.
			observability?: close({
				// Agents observability settings for the Worker.
				agents?: close({
					// Whether Agents observability is enabled for the Worker.
					enabled?: bool

					// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether Agents observability data is persisted for the Worker.
					persist?: bool
				})

				// Whether observability is enabled for the Worker.
				enabled?: bool

				// Real-time Issues settings for the Worker.
				issues?: close({
					// Whether real-time Issues are enabled for the Worker.
					enabled?: bool
				})

				// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
				head_sampling_rate?: number

				// Log settings for the Worker.
				logs?: close({
					// A list of destinations where logs will be exported to.
					destinations?: [...string]

					// Whether logs are enabled for the Worker.
					enabled?: bool

					// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether [invocation
					// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
					// are enabled for the Worker.
					invocation_logs?: bool

					// Whether log persistence is enabled for the Worker.
					persist?: bool
				})

				// Whether query strings are removed from request URLs in logs and traces.
				redact_query_string?: bool

				// Trace settings for the Worker.
				traces?: close({
					// A list of destinations where traces will be exported to.
					destinations?: [...string]

					// Whether traces are enabled for the Worker.
					enabled?: bool

					// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether trace persistence is enabled for the Worker.
					persist?: bool

					// Controls how inbound trace context (traceparent/tracestate) headers on
					// incoming requests are handled. "authenticated" honors inbound trace context
					// only when accompanied by a valid trace auth token. "accept" unconditionally
					// accepts inbound trace context. Requires the trace propagation feature to be
					// enabled. Returns null when the trace propagation feature is not enabled for
					// the account.
					// Available values: "authenticated", "accept".
					propagation_policy?: string
				})
			})

			// When the Worker's most recent deployment was created. `null` if the Worker
			// has never been deployed.
			deployed_on?: string

			// Template configuration used when creating new Previews for this Worker.
			previews_base_config?: close({
				// Cache options used when creating new Previews.
				cache_options?: close({
					// Whether cached responses are shared across Worker version
					// uploads. This is independent of `enabled`. It can stay true
					// while caching is off, so the preference survives turning
					// caching off and back on.
					cross_version_cache?: bool

					// Whether caching is enabled for this Worker.
					enabled?: bool
				})

				// Whether logpush is enabled when creating new Previews.
				logpush?: bool

				// Bindings used when creating new Previews, keyed by binding name.
				env?: [string]: close({
					// The kind of resource that the binding provides.
					type?: string
				})

				// Resource limits enforced at runtime for newly created Previews.
				limits?: close({
					// The amount of CPU time this Worker can use in milliseconds.
					cpu_ms?: number

					// The number of subrequests this Worker can make per request.
					subrequests?: number
				})

				// Observability settings used when creating new Previews.
				observability?: close({
					// Agents observability settings for the Worker.
					agents?: close({
						// Whether Agents observability is enabled for the Worker.
						enabled?: bool

						// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether Agents observability data is persisted for the Worker.
						persist?: bool
					})

					// Whether observability is enabled for the Worker.
					enabled?: bool

					// Real-time Issues settings for the Worker.
					issues?: close({
						// Whether real-time Issues are enabled for the Worker.
						enabled?: bool
					})

					// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Log settings for the Worker.
					logs?: close({
						// A list of destinations where logs will be exported to.
						destinations?: [...string]

						// Whether logs are enabled for the Worker.
						enabled?: bool

						// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether [invocation
						// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
						// are enabled for the Worker.
						invocation_logs?: bool

						// Whether log persistence is enabled for the Worker.
						persist?: bool
					})

					// Whether query strings are removed from request URLs in logs and traces.
					redact_query_string?: bool

					// Trace settings for the Worker.
					traces?: close({
						// A list of destinations where traces will be exported to.
						destinations?: [...string]

						// Whether traces are enabled for the Worker.
						enabled?: bool

						// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether trace persistence is enabled for the Worker.
						persist?: bool

						// Controls how inbound trace context (traceparent/tracestate) headers on
						// incoming requests are handled. "authenticated" honors inbound trace context
						// only when accompanied by a valid trace auth token. "accept" unconditionally
						// accepts inbound trace context. Requires the trace propagation feature to be
						// enabled. Returns null when the trace propagation feature is not enabled for
						// the account.
						// Available values: "authenticated", "accept".
						propagation_policy?: string
					})
				})

				// Placement configuration used when creating new Previews.
				placement?: close({
					// TCP host and port for targeted placement.
					host?: string

					// Array of placement targets (currently limited to single target).
					target?: matchN(1, [close({
						// TCP host:port for targeted placement.
						host?: string

						// HTTP hostname for targeted placement.
						hostname?: string

						// Cloud region in format 'provider:region'.
						region?: string
					}), [...close({
						// TCP host:port for targeted placement.
						host?: string

						// HTTP hostname for targeted placement.
						hostname?: string

						// Cloud region in format 'provider:region'.
						region?: string
					})]])

					// HTTP hostname for targeted placement.
					hostname?: string

					// Enables [Smart
					// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
					//
					// Targeted placement mode.
					// Available values: "smart", "targeted".
					mode?: string

					// Cloud region for targeted placement in format 'provider:region'.
					region?: string
				})

				// Other Workers that should consume logs from newly created Previews.
				tail_consumers?: matchN(1, [close({
					// Name of the consumer Worker.
					name?: string
				}), [...close({
					// Name of the consumer Worker.
					name?: string
				})]])
			})

			// Immutable ID of the Worker.
			id?: string

			// Other resources that reference the Worker and depend on it existing.
			references?: close({
				// Other Workers that reference the Worker as an outbound for a dispatch namespace.
				dispatch_namespace_outbounds?: matchN(1, [close({
					// ID of the dispatch namespace.
					namespace_id?: string

					// Name of the dispatch namespace.
					namespace_name?: string

					// ID of the Worker using the dispatch namespace.
					worker_id?: string

					// Name of the Worker using the dispatch namespace.
					worker_name?: string
				}), [...close({
					// ID of the dispatch namespace.
					namespace_id?: string

					// Name of the dispatch namespace.
					namespace_name?: string

					// ID of the Worker using the dispatch namespace.
					worker_id?: string

					// Name of the Worker using the dispatch namespace.
					worker_name?: string
				})]])

				// Custom domains connected to the Worker.
				domains?: matchN(1, [close({
					// ID of the TLS certificate issued for the custom domain.
					certificate_id?: string

					// Full hostname of the custom domain, including the zone name.
					hostname?: string

					// ID of the custom domain.
					id?: string

					// ID of the zone.
					zone_id?: string

					// Name of the zone.
					zone_name?: string
				}), [...close({
					// ID of the TLS certificate issued for the custom domain.
					certificate_id?: string

					// Full hostname of the custom domain, including the zone name.
					hostname?: string

					// ID of the custom domain.
					id?: string

					// ID of the zone.
					zone_id?: string

					// Name of the zone.
					zone_name?: string
				})]])

				// Other Workers that reference Durable Object classes implemented by the Worker.
				durable_objects?: matchN(1, [close({
					// ID of the Durable Object namespace being used.
					namespace_id?: string

					// Name of the Durable Object namespace being used.
					namespace_name?: string

					// ID of the Worker using the Durable Object implementation.
					worker_id?: string

					// Name of the Worker using the Durable Object implementation.
					worker_name?: string
				}), [...close({
					// ID of the Durable Object namespace being used.
					namespace_id?: string

					// Name of the Durable Object namespace being used.
					namespace_name?: string

					// ID of the Worker using the Durable Object implementation.
					worker_id?: string

					// Name of the Worker using the Durable Object implementation.
					worker_name?: string
				})]])

				// Queues that send messages to the Worker.
				queues?: matchN(1, [close({
					// ID of the queue consumer configuration.
					queue_consumer_id?: string

					// ID of the queue.
					queue_id?: string

					// Name of the queue.
					queue_name?: string
				}), [...close({
					// ID of the queue consumer configuration.
					queue_consumer_id?: string

					// ID of the queue.
					queue_id?: string

					// Name of the queue.
					queue_name?: string
				})]])

				// Other Workers that reference the Worker using [service
				// bindings](https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/).
				workers?: matchN(1, [close({
					// ID of the referencing Worker.
					id?: string

					// Name of the referencing Worker.
					name?: string
				}), [...close({
					// ID of the referencing Worker.
					id?: string

					// Name of the referencing Worker.
					name?: string
				})]])
			})

			// Whether logpush is enabled for the Worker.
			logpush?: bool

			// Subdomain settings for the Worker.
			subdomain?: close({
				// Whether the *.workers.dev subdomain is enabled for the Worker.
				enabled?: bool

				// Prepend a version or preview prefix to this host suffix to form the
				// *.workers.dev [preview
				// URL](https://developers.cloudflare.com/workers/configuration/previews/) the
				// Worker would serve on once previews are enabled, e.g.
				// `https://<prefix>-my-worker.my-subdomain.workers.dev`. Present whenever the
				// account owns a workers.dev subdomain, regardless of whether
				// `previews_enabled` is true, so presence does not imply preview URLs are
				// currently live. Absent only when the account owns no workers.dev subdomain.
				preview_url_suffix?: string

				// Whether [preview
				// URLs](https://developers.cloudflare.com/workers/configuration/previews/) are
				// enabled for the Worker.
				previews_enabled?: bool

				// The address the Worker would serve on once its *.workers.dev subdomain is
				// enabled. Present whenever the account owns a workers.dev subdomain,
				// regardless of whether `enabled` is true, so presence does not imply the
				// Worker is currently live at this URL. Absent only when the account owns no
				// workers.dev subdomain.
				url?: string
			})

			// Name of the Worker.
			name?: string

			// Other Workers that should consume logs from the Worker.
			tail_consumers?: matchN(1, [close({
				// Name of the consumer Worker.
				name?: string
			}), [...close({
				// Name of the consumer Worker.
				name?: string
			})]])

			// Tags associated with the Worker.
			tags?: [...string]

			// When the Worker was most recently updated.
			updated_on?: string
		}), [...close({
			// When the Worker was created.
			created_on?: string

			// Observability settings for the Worker.
			observability?: close({
				// Agents observability settings for the Worker.
				agents?: close({
					// Whether Agents observability is enabled for the Worker.
					enabled?: bool

					// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether Agents observability data is persisted for the Worker.
					persist?: bool
				})

				// Whether observability is enabled for the Worker.
				enabled?: bool

				// Real-time Issues settings for the Worker.
				issues?: close({
					// Whether real-time Issues are enabled for the Worker.
					enabled?: bool
				})

				// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
				head_sampling_rate?: number

				// Log settings for the Worker.
				logs?: close({
					// A list of destinations where logs will be exported to.
					destinations?: [...string]

					// Whether logs are enabled for the Worker.
					enabled?: bool

					// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether [invocation
					// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
					// are enabled for the Worker.
					invocation_logs?: bool

					// Whether log persistence is enabled for the Worker.
					persist?: bool
				})

				// Whether query strings are removed from request URLs in logs and traces.
				redact_query_string?: bool

				// Trace settings for the Worker.
				traces?: close({
					// A list of destinations where traces will be exported to.
					destinations?: [...string]

					// Whether traces are enabled for the Worker.
					enabled?: bool

					// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Whether trace persistence is enabled for the Worker.
					persist?: bool

					// Controls how inbound trace context (traceparent/tracestate) headers on
					// incoming requests are handled. "authenticated" honors inbound trace context
					// only when accompanied by a valid trace auth token. "accept" unconditionally
					// accepts inbound trace context. Requires the trace propagation feature to be
					// enabled. Returns null when the trace propagation feature is not enabled for
					// the account.
					// Available values: "authenticated", "accept".
					propagation_policy?: string
				})
			})

			// When the Worker's most recent deployment was created. `null` if the Worker
			// has never been deployed.
			deployed_on?: string

			// Template configuration used when creating new Previews for this Worker.
			previews_base_config?: close({
				// Cache options used when creating new Previews.
				cache_options?: close({
					// Whether cached responses are shared across Worker version
					// uploads. This is independent of `enabled`. It can stay true
					// while caching is off, so the preference survives turning
					// caching off and back on.
					cross_version_cache?: bool

					// Whether caching is enabled for this Worker.
					enabled?: bool
				})

				// Whether logpush is enabled when creating new Previews.
				logpush?: bool

				// Bindings used when creating new Previews, keyed by binding name.
				env?: [string]: close({
					// The kind of resource that the binding provides.
					type?: string
				})

				// Resource limits enforced at runtime for newly created Previews.
				limits?: close({
					// The amount of CPU time this Worker can use in milliseconds.
					cpu_ms?: number

					// The number of subrequests this Worker can make per request.
					subrequests?: number
				})

				// Observability settings used when creating new Previews.
				observability?: close({
					// Agents observability settings for the Worker.
					agents?: close({
						// Whether Agents observability is enabled for the Worker.
						enabled?: bool

						// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether Agents observability data is persisted for the Worker.
						persist?: bool
					})

					// Whether observability is enabled for the Worker.
					enabled?: bool

					// Real-time Issues settings for the Worker.
					issues?: close({
						// Whether real-time Issues are enabled for the Worker.
						enabled?: bool
					})

					// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
					head_sampling_rate?: number

					// Log settings for the Worker.
					logs?: close({
						// A list of destinations where logs will be exported to.
						destinations?: [...string]

						// Whether logs are enabled for the Worker.
						enabled?: bool

						// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether [invocation
						// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
						// are enabled for the Worker.
						invocation_logs?: bool

						// Whether log persistence is enabled for the Worker.
						persist?: bool
					})

					// Whether query strings are removed from request URLs in logs and traces.
					redact_query_string?: bool

					// Trace settings for the Worker.
					traces?: close({
						// A list of destinations where traces will be exported to.
						destinations?: [...string]

						// Whether traces are enabled for the Worker.
						enabled?: bool

						// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%).
						head_sampling_rate?: number

						// Whether trace persistence is enabled for the Worker.
						persist?: bool

						// Controls how inbound trace context (traceparent/tracestate) headers on
						// incoming requests are handled. "authenticated" honors inbound trace context
						// only when accompanied by a valid trace auth token. "accept" unconditionally
						// accepts inbound trace context. Requires the trace propagation feature to be
						// enabled. Returns null when the trace propagation feature is not enabled for
						// the account.
						// Available values: "authenticated", "accept".
						propagation_policy?: string
					})
				})

				// Placement configuration used when creating new Previews.
				placement?: close({
					// TCP host and port for targeted placement.
					host?: string

					// Array of placement targets (currently limited to single target).
					target?: matchN(1, [close({
						// TCP host:port for targeted placement.
						host?: string

						// HTTP hostname for targeted placement.
						hostname?: string

						// Cloud region in format 'provider:region'.
						region?: string
					}), [...close({
						// TCP host:port for targeted placement.
						host?: string

						// HTTP hostname for targeted placement.
						hostname?: string

						// Cloud region in format 'provider:region'.
						region?: string
					})]])

					// HTTP hostname for targeted placement.
					hostname?: string

					// Enables [Smart
					// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
					//
					// Targeted placement mode.
					// Available values: "smart", "targeted".
					mode?: string

					// Cloud region for targeted placement in format 'provider:region'.
					region?: string
				})

				// Other Workers that should consume logs from newly created Previews.
				tail_consumers?: matchN(1, [close({
					// Name of the consumer Worker.
					name?: string
				}), [...close({
					// Name of the consumer Worker.
					name?: string
				})]])
			})

			// Immutable ID of the Worker.
			id?: string

			// Other resources that reference the Worker and depend on it existing.
			references?: close({
				// Other Workers that reference the Worker as an outbound for a dispatch namespace.
				dispatch_namespace_outbounds?: matchN(1, [close({
					// ID of the dispatch namespace.
					namespace_id?: string

					// Name of the dispatch namespace.
					namespace_name?: string

					// ID of the Worker using the dispatch namespace.
					worker_id?: string

					// Name of the Worker using the dispatch namespace.
					worker_name?: string
				}), [...close({
					// ID of the dispatch namespace.
					namespace_id?: string

					// Name of the dispatch namespace.
					namespace_name?: string

					// ID of the Worker using the dispatch namespace.
					worker_id?: string

					// Name of the Worker using the dispatch namespace.
					worker_name?: string
				})]])

				// Custom domains connected to the Worker.
				domains?: matchN(1, [close({
					// ID of the TLS certificate issued for the custom domain.
					certificate_id?: string

					// Full hostname of the custom domain, including the zone name.
					hostname?: string

					// ID of the custom domain.
					id?: string

					// ID of the zone.
					zone_id?: string

					// Name of the zone.
					zone_name?: string
				}), [...close({
					// ID of the TLS certificate issued for the custom domain.
					certificate_id?: string

					// Full hostname of the custom domain, including the zone name.
					hostname?: string

					// ID of the custom domain.
					id?: string

					// ID of the zone.
					zone_id?: string

					// Name of the zone.
					zone_name?: string
				})]])

				// Other Workers that reference Durable Object classes implemented by the Worker.
				durable_objects?: matchN(1, [close({
					// ID of the Durable Object namespace being used.
					namespace_id?: string

					// Name of the Durable Object namespace being used.
					namespace_name?: string

					// ID of the Worker using the Durable Object implementation.
					worker_id?: string

					// Name of the Worker using the Durable Object implementation.
					worker_name?: string
				}), [...close({
					// ID of the Durable Object namespace being used.
					namespace_id?: string

					// Name of the Durable Object namespace being used.
					namespace_name?: string

					// ID of the Worker using the Durable Object implementation.
					worker_id?: string

					// Name of the Worker using the Durable Object implementation.
					worker_name?: string
				})]])

				// Queues that send messages to the Worker.
				queues?: matchN(1, [close({
					// ID of the queue consumer configuration.
					queue_consumer_id?: string

					// ID of the queue.
					queue_id?: string

					// Name of the queue.
					queue_name?: string
				}), [...close({
					// ID of the queue consumer configuration.
					queue_consumer_id?: string

					// ID of the queue.
					queue_id?: string

					// Name of the queue.
					queue_name?: string
				})]])

				// Other Workers that reference the Worker using [service
				// bindings](https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/).
				workers?: matchN(1, [close({
					// ID of the referencing Worker.
					id?: string

					// Name of the referencing Worker.
					name?: string
				}), [...close({
					// ID of the referencing Worker.
					id?: string

					// Name of the referencing Worker.
					name?: string
				})]])
			})

			// Whether logpush is enabled for the Worker.
			logpush?: bool

			// Subdomain settings for the Worker.
			subdomain?: close({
				// Whether the *.workers.dev subdomain is enabled for the Worker.
				enabled?: bool

				// Prepend a version or preview prefix to this host suffix to form the
				// *.workers.dev [preview
				// URL](https://developers.cloudflare.com/workers/configuration/previews/) the
				// Worker would serve on once previews are enabled, e.g.
				// `https://<prefix>-my-worker.my-subdomain.workers.dev`. Present whenever the
				// account owns a workers.dev subdomain, regardless of whether
				// `previews_enabled` is true, so presence does not imply preview URLs are
				// currently live. Absent only when the account owns no workers.dev subdomain.
				preview_url_suffix?: string

				// Whether [preview
				// URLs](https://developers.cloudflare.com/workers/configuration/previews/) are
				// enabled for the Worker.
				previews_enabled?: bool

				// The address the Worker would serve on once its *.workers.dev subdomain is
				// enabled. Present whenever the account owns a workers.dev subdomain,
				// regardless of whether `enabled` is true, so presence does not imply the
				// Worker is currently live at this URL. Absent only when the account owns no
				// workers.dev subdomain.
				url?: string
			})

			// Name of the Worker.
			name?: string

			// Other Workers that should consume logs from the Worker.
			tail_consumers?: matchN(1, [close({
				// Name of the consumer Worker.
				name?: string
			}), [...close({
				// Name of the consumer Worker.
				name?: string
			})]])

			// Tags associated with the Worker.
			tags?: [...string]

			// When the Worker was most recently updated.
			updated_on?: string
		})]])
	})
}
