package res

cloudflare_workers_script: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/cloudflare_workers_script")
	close({
		// Identifier.
		account_id!: string

		// Annotations for the version created by this upload.
		annotations?: close({
			// Human-readable message about the version. Truncated to 1000 bytes if longer.
			workers_message?: string

			// User-provided identifier for the version. Maximum 100 bytes.
			workers_tag?: string

			// Indicates the trigger that created this version. Server-set value.
			workers_triggered_by?: string
		})

		// When set to "strict", the upload will fail with error 10057 if any `inherit`
		// type bindings cannot be resolved against the latest uploaded version of the
		// Worker, which may not be the deployed version. Without this, unresolvable
		// inherit bindings are silently dropped.
		// Available values: "strict".
		bindings_inherit?: string

		// Configuration for assets within a Worker.
		assets?: close({
			// The SHA-256 hash of the asset manifest of files to upload.
			asset_manifest_sha256?: string

			// Configuration for assets within a Worker.
			config?: close({
				// The public URL path prefix under which assets are served. A null request
				// value resets it to `/`; responses represent the root as `/`. All versions in
				// a gradual deployment must use the same canonical value. To change it, first
				// deploy the version containing the change at 100%.
				base_path?: string

				// The contents of a _headers file (used to attach custom headers on asset responses).
				headers?: string

				// Determines the redirects and rewrites of requests for HTML content.
				// Available values: "auto-trailing-slash", "force-trailing-slash", "drop-trailing-slash", "none".
				html_handling?: string

				// Determines the response when a request does not match a static asset, and
				// there is no Worker script.
				// Available values: "none", "404-page", "single-page-application".
				not_found_handling?: string

				// The contents of a _redirects file (used to apply redirects or proxy paths
				// ahead of asset serving).
				redirects?: string

				// When a boolean true, requests will always invoke the Worker script.
				// Otherwise, attempt to serve an asset matching the request, falling back to
				// the Worker script. When a list of strings, contains path rules to control
				// routing to either the Worker or assets. Glob (*) and negative (!) rules are
				// supported. Rules must start with either '/' or '!/'. At least one
				// non-negative rule must be provided, and negative rules have higher
				// precedence than non-negative rules.
				run_worker_first?: _
			})

			// Path to the directory containing asset files to upload.
			directory?: string

			// Token provided upon successful upload of all files from a registered manifest.
			jwt?: string
		})

		// Name of the uploaded file that contains the script (e.g. the file adding a
		// listener to the `fetch` event). Indicates a `service worker syntax` Worker.
		body_part?: string

		// List of bindings attached to a Worker. You can find more about bindings on
		// our docs:
		// https://developers.cloudflare.com/workers/configuration/multipart-upload-metadata/#bindings.
		bindings?: matchN(1, [close({
			// Algorithm-specific key parameters. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#algorithm).
			algorithm?: string

			// Outbound worker.
			outbound?: close({
				// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
				params?: matchN(1, [close({
					// Name of the parameter.
					name!: string
				}), [...close({
					// Name of the parameter.
					name!: string
				})]])

				// Outbound worker.
				worker?: close({
					// Entrypoint to invoke on the outbound worker.
					entrypoint?: string

					// Environment of the outbound worker.
					environment?: string

					// Name of the outbound worker.
					service?: string
				})
			})

			// List of allowed destination addresses.
			allowed_destination_addresses?: [...string]

			// Retry policy for calls made to the Durable Object through this binding.
			// Omitted or null properties use the runtime defaults. These limits are upper
			// bounds and do not enable retries for otherwise ineligible calls.
			retry?: close({
				// Maximum number of retries after the initial request, not the total number of
				// attempts. Defaults to 4. Zero disables retries.
				max_attempts?: number

				// Retry timeout in milliseconds, measured from the start of the call. No retry
				// starts after it expires, and a retry still running when it expires is
				// cancelled. This is not a request timeout; it does not limit the initial
				// request, which is still subject to any timeouts set by your Worker. Defaults
				// to 10000.
				timeout_ms?: number
			})

			// List of allowed sender addresses.
			allowed_sender_addresses?: [...string]

			// A simple rate limit.
			simple?: close({
				// The rate limit value.
				limit!: number

				// Duration in seconds to apply the mitigation action after the rate limit is
				// exceeded. Valid values are 0 (disabled), 10, or multiples of 60 up to 86400.
				// Must be greater than or equal to the period when non-zero.
				mitigation_timeout?: number

				// The rate limit period in seconds.
				period!: number
			})

			// ID of the Flagship app to bind to for feature flag evaluation.
			app_id?: string

			// R2 bucket to bind to.
			bucket_name?: string

			// Identifier of the certificate to bind to.
			certificate_id?: string

			// The exported class name of the Durable Object.
			class_name?: string

			// Identifier of the D1 database to bind to.
			database_id?: string

			// The name of the dataset to bind to.
			dataset?: string

			// Destination address for the email.
			destination_address?: string

			// The dispatch namespace the Durable Object script belongs to.
			dispatch_namespace?: string

			// Entrypoint to invoke on the target Worker.
			entrypoint?: string

			// The environment of the script_name to bind to.
			environment?: string

			// Data format of the key. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#format).
			// Available values: "raw", "pkcs8", "spki", "jwk".
			format?: string

			// Identifier of the D1 database to bind to.
			id?: string

			// Name of the Vectorize index to bind to.
			index_name?: string

			// The user-chosen instance name. Must exist at deploy time. The worker can
			// search, chat, update, and manage items/jobs on this instance.
			instance_name?: string

			// JSON data to use.
			json?: string

			// The
			// [jurisdiction](https://developers.cloudflare.com/r2/reference/data-location/#jurisdictional-restrictions)
			// of the R2 bucket.
			// Available values: "eu", "fedramp", "fedramp-high", "us".
			jurisdiction?: string

			// Base64-encoded key data. Required if `format` is "raw", "pkcs8", or "spki".
			key_base64?: string

			// Key data in [JSON Web
			// Key](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#json_web_key)
			// format. Required if `format` is "jwk".
			key_jwk?: string

			// A JavaScript variable name for the binding.
			name!: string

			// The namespace the instance belongs to. Defaults to "default" if omitted.
			// Customers who don't use namespaces can simply omit this field.
			namespace?: string

			// Namespace identifier tag.
			namespace_id?: string

			// Identifier of the network to bind to. Only "cf1:network" is currently
			// supported. Mutually exclusive with tunnel_id.
			network_id?: string

			// The old name of the inherited binding. If set, the binding will be renamed
			// from `old_name` to `name` in the new version. If not set, the binding will
			// keep the same name between versions.
			old_name?: string

			// The name of the file containing the data content. Only accepted for `service
			// worker syntax` Workers.
			part?: string

			// Name of the Pipeline to bind to.
			pipeline?: string

			// Name of the Queue to bind to.
			queue_name?: string

			// The script where the Durable Object is defined, if it is external to this Worker.
			script_name?: string

			// Name of the secret in the store.
			secret_name?: string

			// Name of Worker to bind to.
			service?: string

			// Identifier of the VPC service to bind to.
			service_id?: string

			// ID of the store containing the secret.
			store_id?: string

			// ID of a K2 stream owned by the account deploying the Worker.
			stream?: string

			// The text value to use.
			text?: string

			// UUID of the Cloudflare Tunnel to bind to. Mutually exclusive with network_id.
			tunnel_id?: string

			// The kind of resource that the binding provides.
			// Available values: "ai", "ai_search", "ai_search_namespace", "messaging",
			// "analytics_engine", "artifacts", "assets", "browser", "d1", "data_blob",
			// "dispatch_namespace", "durable_object_namespace", "hyperdrive", "inherit",
			// "images", "json", "kv_namespace", "media", "mtls_certificate", "plain_text",
			// "pipelines", "k2", "queue", "ratelimit", "r2_bucket", "secret_text",
			// "send_email", "service", "text_blob", "vectorize", "version_metadata",
			// "secrets_store_secret", "flagship", "secret_key", "workflow", "wasm_module",
			// "vpc_service", "vpc_network", "worker_loader".
			type!: string

			// Allowed operations with the key. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#keyUsages).
			usages?: [...string]

			// Identifier for the version to inherit the binding from. This can be a version
			// ID, or the literal "latest" to inherit from the most recently uploaded
			// version, which may not be the deployed version. Defaults to "latest". Only
			// the Workers API version endpoints under
			// `/accounts/{account_id}/workers/workers/{worker_id}/versions` accept a
			// version ID. Other endpoints, including script upload and script version
			// upload, accept only "latest" and reject a version ID with error 10057.
			version_id?: string

			// Name of the Workflow to bind to.
			workflow_name?: string
		}), [...close({
			// Algorithm-specific key parameters. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#algorithm).
			algorithm?: string

			// Outbound worker.
			outbound?: close({
				// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
				params?: matchN(1, [close({
					// Name of the parameter.
					name!: string
				}), [...close({
					// Name of the parameter.
					name!: string
				})]])

				// Outbound worker.
				worker?: close({
					// Entrypoint to invoke on the outbound worker.
					entrypoint?: string

					// Environment of the outbound worker.
					environment?: string

					// Name of the outbound worker.
					service?: string
				})
			})

			// List of allowed destination addresses.
			allowed_destination_addresses?: [...string]

			// Retry policy for calls made to the Durable Object through this binding.
			// Omitted or null properties use the runtime defaults. These limits are upper
			// bounds and do not enable retries for otherwise ineligible calls.
			retry?: close({
				// Maximum number of retries after the initial request, not the total number of
				// attempts. Defaults to 4. Zero disables retries.
				max_attempts?: number

				// Retry timeout in milliseconds, measured from the start of the call. No retry
				// starts after it expires, and a retry still running when it expires is
				// cancelled. This is not a request timeout; it does not limit the initial
				// request, which is still subject to any timeouts set by your Worker. Defaults
				// to 10000.
				timeout_ms?: number
			})

			// List of allowed sender addresses.
			allowed_sender_addresses?: [...string]

			// A simple rate limit.
			simple?: close({
				// The rate limit value.
				limit!: number

				// Duration in seconds to apply the mitigation action after the rate limit is
				// exceeded. Valid values are 0 (disabled), 10, or multiples of 60 up to 86400.
				// Must be greater than or equal to the period when non-zero.
				mitigation_timeout?: number

				// The rate limit period in seconds.
				period!: number
			})

			// ID of the Flagship app to bind to for feature flag evaluation.
			app_id?: string

			// R2 bucket to bind to.
			bucket_name?: string

			// Identifier of the certificate to bind to.
			certificate_id?: string

			// The exported class name of the Durable Object.
			class_name?: string

			// Identifier of the D1 database to bind to.
			database_id?: string

			// The name of the dataset to bind to.
			dataset?: string

			// Destination address for the email.
			destination_address?: string

			// The dispatch namespace the Durable Object script belongs to.
			dispatch_namespace?: string

			// Entrypoint to invoke on the target Worker.
			entrypoint?: string

			// The environment of the script_name to bind to.
			environment?: string

			// Data format of the key. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#format).
			// Available values: "raw", "pkcs8", "spki", "jwk".
			format?: string

			// Identifier of the D1 database to bind to.
			id?: string

			// Name of the Vectorize index to bind to.
			index_name?: string

			// The user-chosen instance name. Must exist at deploy time. The worker can
			// search, chat, update, and manage items/jobs on this instance.
			instance_name?: string

			// JSON data to use.
			json?: string

			// The
			// [jurisdiction](https://developers.cloudflare.com/r2/reference/data-location/#jurisdictional-restrictions)
			// of the R2 bucket.
			// Available values: "eu", "fedramp", "fedramp-high", "us".
			jurisdiction?: string

			// Base64-encoded key data. Required if `format` is "raw", "pkcs8", or "spki".
			key_base64?: string

			// Key data in [JSON Web
			// Key](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#json_web_key)
			// format. Required if `format` is "jwk".
			key_jwk?: string

			// A JavaScript variable name for the binding.
			name!: string

			// The namespace the instance belongs to. Defaults to "default" if omitted.
			// Customers who don't use namespaces can simply omit this field.
			namespace?: string

			// Namespace identifier tag.
			namespace_id?: string

			// Identifier of the network to bind to. Only "cf1:network" is currently
			// supported. Mutually exclusive with tunnel_id.
			network_id?: string

			// The old name of the inherited binding. If set, the binding will be renamed
			// from `old_name` to `name` in the new version. If not set, the binding will
			// keep the same name between versions.
			old_name?: string

			// The name of the file containing the data content. Only accepted for `service
			// worker syntax` Workers.
			part?: string

			// Name of the Pipeline to bind to.
			pipeline?: string

			// Name of the Queue to bind to.
			queue_name?: string

			// The script where the Durable Object is defined, if it is external to this Worker.
			script_name?: string

			// Name of the secret in the store.
			secret_name?: string

			// Name of Worker to bind to.
			service?: string

			// Identifier of the VPC service to bind to.
			service_id?: string

			// ID of the store containing the secret.
			store_id?: string

			// ID of a K2 stream owned by the account deploying the Worker.
			stream?: string

			// The text value to use.
			text?: string

			// UUID of the Cloudflare Tunnel to bind to. Mutually exclusive with network_id.
			tunnel_id?: string

			// The kind of resource that the binding provides.
			// Available values: "ai", "ai_search", "ai_search_namespace", "messaging",
			// "analytics_engine", "artifacts", "assets", "browser", "d1", "data_blob",
			// "dispatch_namespace", "durable_object_namespace", "hyperdrive", "inherit",
			// "images", "json", "kv_namespace", "media", "mtls_certificate", "plain_text",
			// "pipelines", "k2", "queue", "ratelimit", "r2_bucket", "secret_text",
			// "send_email", "service", "text_blob", "vectorize", "version_metadata",
			// "secrets_store_secret", "flagship", "secret_key", "workflow", "wasm_module",
			// "vpc_service", "vpc_network", "worker_loader".
			type!: string

			// Allowed operations with the key. [Learn
			// more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#keyUsages).
			usages?: [...string]

			// Identifier for the version to inherit the binding from. This can be a version
			// ID, or the literal "latest" to inherit from the most recently uploaded
			// version, which may not be the deployed version. Defaults to "latest". Only
			// the Workers API version endpoints under
			// `/accounts/{account_id}/workers/workers/{worker_id}/versions` accept a
			// version ID. Other endpoints, including script upload and script version
			// upload, accept only "latest" and reject a version ID with error 10057.
			version_id?: string

			// Name of the Workflow to bind to.
			workflow_name?: string
		})]])

		// Date indicating targeted support in the Workers runtime. Backwards
		// incompatible fixes to the runtime following this date will not affect this
		// Worker.
		compatibility_date?: string

		// Global CacheW configuration for the Worker. When caching is on,
		// the platform provisions a `cloudflare.app` zone for the Worker.
		// A `type: worker` entry in the `exports` map can override this
		// value for a single entrypoint.
		cache_options?: close({
			// Whether cached responses are shared across Worker version
			// uploads. This is independent of `enabled`. It can stay true
			// while caching is off, so the preference survives turning
			// caching off and back on.
			cross_version_cache?: bool

			// Whether caching is enabled for this Worker.
			enabled?: bool
		})

		// Flags that enable or disable certain features in the Workers runtime. Used to
		// enable upcoming features or opt in or out of specific changes not included
		// in a `compatibility_date`.
		compatibility_flags?: [...string]

		// Choose whether to apply Durable Object code updates immediately or defer
		// them. When omitted, the default strategy applies.
		code_update_strategy?: close({
			// Set the maximum number of seconds to wait before forcing the update. When
			// omitted, the default maximum delay applies.
			max_delay?: number

			// Apply Durable Object code updates immediately.
			// Available values: "immediate", "deferred".
			mode!: string
		})

		// Module or Service Worker contents of the Worker. Conflicts with `content_file`.
		content?: string

		// Path to a file containing the Module or Service Worker contents of the
		// Worker. Conflicts with `content`. Must be paired with `content_sha256`.
		content_file?: string

		// SHA-256 hash of the Worker contents. Used to trigger updates when source code
		// changes. Must be provided when `content_file` is specified.
		content_sha256?: string

		// Content-Type of the Worker. Required if uploading a non-JavaScript Worker (e.g. "text/x-python").
		content_type?: string

		// When the script was created.
		created_on?: string

		// Hashed script content, can be used in a If-None-Match header when updating.
		etag?: string

		// Per-entrypoint export configuration. Keys are the export names; values
		// describe the entrypoint's kind and per-entrypoint cache behavior.
		exports?: [string]: close({
			// Per-entrypoint cache override. When present, this overrides the top-level
			// `cache_options` for this specific entrypoint.
			cache?: close({
				// Whether caching is enabled for this entrypoint.
				enabled!: bool
			})

			// The kind of entrypoint. A `type: worker` entry overrides the top-level
			// `cache_options` for this specific entrypoint.
			type!: string
		})

		// Additional modules and data files to include in the multipart Worker upload.
		// Map keys are multipart part names referenced by binding `part` values and
		// module imports.
		files?: [string]: close({
			// Base64-encoded file content.
			content_base64?: string

			// Path to the file content.
			content_file?: string

			// SHA-256 hash of the file content, used to detect changes and remote drift.
			content_sha256?: string

			// Content type of the file, such as `application/wasm`, `text/plain`, or
			// `application/octet-stream`.
			content_type!: string
		})

		// If true, delete the Worker even when other Workers still reference it.
		// Service bindings in those Workers may be left broken. Durable Object
		// namespaces implemented by the deleted Worker are deleted even if other
		// Workers reference them.
		force?: bool

		// The names of handlers exported as part of the default export.
		handlers?: [...string]

		// Whether a Worker contains assets.
		has_assets?: bool

		// Whether a Worker contains modules.
		has_modules?: bool

		// Name of the script, used in URLs and route configuration.
		id?: string

		// Retain assets which exist for a previously uploaded Worker version; used in
		// lieu of providing a completion token. An explicit `assets` upload takes
		// precedence over `keep_assets`.
		keep_assets?: bool

		// List of binding types to keep from previous_upload.
		keep_bindings?: [...string]

		// The client most recently used to deploy this Worker.
		last_deployed_from?: string

		// Limits to apply for this Worker.
		limits?: close({
			// The amount of CPU time this Worker can use in milliseconds.
			cpu_ms?: number

			// The number of subrequests this Worker can make per request.
			subrequests?: number
		})

		// Whether Logpush is turned on for the Worker.
		logpush?: bool

		// Name of the uploaded file that contains the main module (e.g. the file
		// exporting a `fetch` handler). Indicates a `module syntax` Worker.
		main_module?: string

		// The tag of the Durable Object migration that was most recently applied for this Worker.
		migration_tag?: string

		// Migrations to apply for Durable Objects associated with this Worker.
		migrations?: close({
			// A list of classes to delete Durable Object namespaces from.
			deleted_classes?: [...string]

			// A list of classes with Durable Object namespaces that were renamed.
			renamed_classes?: matchN(1, [close({
				from?: string
				to?:   string
			}), [...close({
				from?: string
				to?:   string
			})]])

			// A list of classes to create Durable Object namespaces from.
			new_classes?: [...string]

			// Migrations to apply in order.
			steps?: matchN(1, [close({
				// A list of classes to delete Durable Object namespaces from.
				deleted_classes?: [...string]

				// A list of classes with Durable Object namespaces that were renamed.
				renamed_classes?: matchN(1, [close({
					from?: string
					to?:   string
				}), [...close({
					from?: string
					to?:   string
				})]])

				// A list of classes to create Durable Object namespaces from.
				new_classes?: [...string]

				// A list of transfers for Durable Object namespaces from a different Worker and
				// class to a class defined in this Worker.
				transferred_classes?: matchN(1, [close({
					from?:        string
					from_script?: string
					to?:          string
				}), [...close({
					from?:        string
					from_script?: string
					to?:          string
				})]])

				// A list of classes to create Durable Object namespaces with SQLite from.
				new_sqlite_classes?: [...string]
			}), [...close({
				// A list of classes to delete Durable Object namespaces from.
				deleted_classes?: [...string]

				// A list of classes with Durable Object namespaces that were renamed.
				renamed_classes?: matchN(1, [close({
					from?: string
					to?:   string
				}), [...close({
					from?: string
					to?:   string
				})]])

				// A list of classes to create Durable Object namespaces from.
				new_classes?: [...string]

				// A list of transfers for Durable Object namespaces from a different Worker and
				// class to a class defined in this Worker.
				transferred_classes?: matchN(1, [close({
					from?:        string
					from_script?: string
					to?:          string
				}), [...close({
					from?:        string
					from_script?: string
					to?:          string
				})]])

				// A list of classes to create Durable Object namespaces with SQLite from.
				new_sqlite_classes?: [...string]
			})]])

			// A list of classes to create Durable Object namespaces with SQLite from.
			new_sqlite_classes?: [...string]

			// A list of transfers for Durable Object namespaces from a different Worker and
			// class to a class defined in this Worker.
			transferred_classes?: matchN(1, [close({
				from?:        string
				from_script?: string
				to?:          string
			}), [...close({
				from?:        string
				from_script?: string
				to?:          string
			})]])

			// Tag to set as the latest migration tag.
			new_tag?: string

			// Tag used to verify against the latest migration tag for this Worker. If they
			// don't match, the upload is rejected.
			old_tag?: string
		})

		// When the script was last modified.
		modified_on?: string

		// Named exports, such as Durable Object class implementations and named entrypoints.
		named_handlers?: matchN(1, [close({
			// The names of handlers exported as part of the named export.
			handlers?: [...string]

			// The name of the export.
			name?: string
		}), [...close({
			// The names of handlers exported as part of the named export.
			handlers?: [...string]

			// The name of the export.
			name?: string
		})]])

		// Observability settings for the Worker.
		observability?: close({
			// Agents observability settings for the Worker.
			agents?: close({
				// Whether Agents observability is enabled for the Worker.
				enabled?: bool

				// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 =
				// 10%). Defaults to the root head_sampling_rate.
				head_sampling_rate?: number

				// Whether Agents observability data is persisted for the Worker.
				persist?: bool
			})

			// Whether observability is enabled for the Worker.
			enabled!: bool

			// Real-time Issues settings for the Worker.
			issues?: close({
				// Whether real-time Issues are enabled for the Worker.
				enabled?: bool
			})

			// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
			head_sampling_rate?: number

			// Log settings for the Worker.
			logs?: close({
				// A list of destinations where logs will be exported to.
				destinations?: [...string]

				// Whether logs are enabled for the Worker.
				enabled!: bool

				// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
				head_sampling_rate?: number

				// Whether [invocation
				// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
				// are enabled for the Worker.
				invocation_logs!: bool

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

				// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
				head_sampling_rate?: number

				// Whether trace persistence is enabled for the Worker.
				persist?: bool

				// Controls how inbound trace context (traceparent/tracestate) headers on
				// incoming requests are handled. "authenticated" (default) honors inbound
				// trace context only when accompanied by a valid trace auth token. "accept"
				// unconditionally accepts inbound trace context. Requires the trace
				// propagation feature to be enabled.
				// Available values: "authenticated", "accept".
				propagation_policy?: string
			})
		})

		// The list of npm packages that were installed and used when this Worker was built.
		package_dependencies?: matchN(1, [close({
			// The exact version that was resolved and installed by the package manager.
			installed_version!: string

			// The npm package name.
			name!: string

			// The version constraint as written in package.json.
			package_json_version!: string
		}), [...close({
			// The exact version that was resolved and installed by the package manager.
			installed_version!: string

			// The npm package name.
			name!: string

			// The version constraint as written in package.json.
			package_json_version!: string
		})]])

		// Configuration for [Smart
		// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
		// Specify mode='smart' for Smart Placement, or mode='targeted' with one target
		// for targeted placement. The top-level region, hostname and host are not
		// supported.
		placement?: close({
			// Not supported: setting it fails validation. Use mode='targeted' and target =
			// [{ host = "db.example.com:5432" }] instead.
			host?: string

			// Array of placement targets (currently limited to single target). Requires mode='targeted'.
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

			// Not supported: setting it fails validation. Use mode='targeted' and target =
			// [{ hostname = "api.example.com" }] instead.
			hostname?: string

			// The last time the script was analyzed for [Smart
			// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
			last_analyzed_at?: string

			// Placement mode. "smart" enables [Smart
			// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
			// "targeted" runs the Worker near the one entry in target, which is required.
			// Available values: "smart", "targeted".
			mode?: string

			// Not supported: setting it fails validation. Use mode='targeted' and target =
			// [{ region = "aws:us-east-1" }] instead.
			region?: string

			// Status of [Smart
			// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
			// Available values: "SUCCESS", "UNSUPPORTED_APPLICATION", "INSUFFICIENT_INVOCATIONS".
			status?: string
		})

		// Name of the script, used in URLs and route configuration.
		script_name!:     string
		startup_time_ms?: number

		// List of Workers that will consume logs from the attached Worker.
		tail_consumers?: matchN(1, [close({
			// Optional environment if the Worker utilizes one.
			environment?: string

			// Optional dispatch namespace the script belongs to.
			namespace?: string

			// Name of Worker that is to be the consumer.
			service!: string
		}), [...close({
			// Optional environment if the Worker utilizes one.
			environment?: string

			// Optional dispatch namespace the script belongs to.
			namespace?: string

			// Name of Worker that is to be the consumer.
			service!: string
		})]])

		// Usage model for the Worker invocations.
		// Available values: "standard", "bundled", "unbound".
		usage_model?: string
	})
}
