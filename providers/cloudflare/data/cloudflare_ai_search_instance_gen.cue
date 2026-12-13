package data

cloudflare_ai_search_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_ai_search_instance")
	close({
		account_id?:    string
		ai_gateway_id?: string

		// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI
		// Chat Completions API. An empty string uses the configured or default model.
		aisearch_model?: string
		cache?:          bool

		// Available values: "super_strict_match", "close_enough", "flexible_friend", "anything_goes".
		cache_threshold?: string

		// Cache entry TTL in seconds. Allowed values: 600 (10min), 1800 (30min), 3600
		// (1h), 7200 (2h), 21600 (6h), 43200 (12h), 86400 (24h), 172800 (48h), 259200
		// (72h), 518400 (6d).
		// Available values: 600, 1800, 3600, 7200, 21600, 43200, 86400, 172800, 259200, 518400.
		cache_ttl?:     number
		chunk_overlap?: number
		chunk_size?:    number
		created_at?:    string
		created_by?:    string
		custom_metadata?: matchN(1, [close({
			// Available values: "text", "number", "boolean", "datetime".
			data_type?:  string
			field_name?: string
		}), [...close({
			// Available values: "text", "number", "boolean", "datetime".
			data_type?:  string
			field_name?: string
		})]])
		embedding_model?: string
		enable?:          bool
		engine_version?:  number
		filter?: close({
			// Return only instances with this exact Search for Agents hostname (case-insensitive).
			hostname?: string

			// Field to order results by.
			// Available values: "created_at".
			order_by?: string

			// Order direction.
			// Available values: "asc", "desc".
			order_by_direction?: string

			// Filter instances whose id contains this string (case-insensitive).
			search?: string
		})

		// Available values: "max", "rrf".
		fusion_method?: string
		id?:            string

		// Controls which storage backends indexing uses. Defaults to vector and keyword
		// indexing for new instances. When set, both vector and keyword are required.
		index_method?: close({
			// Enable keyword (BM25) storage backend.
			keyword?: bool

			// Enable vector (embedding) storage backend.
			vector?: bool
		})
		indexing_options?: close({
			// Generates a per-file summary, topics, and keywords during indexing for text
			// files and media transcripts of at least three chunks. The summary and
			// keywords are stored as the item's context metadata (a context you set is
			// kept), and the topics are added to chunk context headers where they fit.
			// Best effort: a file whose summary fails is indexed without one. The model
			// calls are billed to your account through the instance's AI Gateway. Changing
			// this triggers a full re-index. Defaults to false.
			file_summary?: bool

			// Tokenizer used for keyword search indexing. porter provides word-level
			// tokenization with Porter stemming (good for natural language queries).
			// trigram enables character-level substring matching (good for partial
			// matches, code, identifiers). Changing this rebuilds the keyword index and
			// triggers a full re-index. Defaults to porter on create; on update, omitting
			// it keeps the current tokenizer.
			// Available values: "porter", "trigram".
			keyword_tokenizer?: string

			// Enables OCR ingestion for PDFs and images. Changing this triggers a full
			// re-index. Defaults to false.
			use_ocr?: bool
		})
		last_activity?:   string
		max_num_results?: number
		metadata?: close({
			created_from_aisearch_wizard?: bool
			created_from_emdash_plugin?: close({
				// Available values: "native", "rest".
				type?:    string
				version?: string
			})
			worker_domain?: string
		})
		modified_at?:        string
		modified_by?:        string
		namespace?:          string
		paused?:             bool
		public_endpoint_id?: string
		reranking?:          bool
		reranking_model?:    string

		// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI
		// Chat Completions API. An empty string uses the configured or default model.
		rewrite_model?: string
		public_endpoint_params?: close({
			authorized_hosts?: [...string]
			chat_completions_endpoint?: close({
				// Disable chat completions endpoint for this public endpoint.
				disabled?: bool
			})

			// Custom domain hostnames that alias this public endpoint. GET and create
			// responses return the current set; on update (PUT) this field is only echoed
			// back when supplied in the request body, otherwise it is null (omit it to
			// leave domains unchanged).
			custom_domains?: [...string]
			mcp?: close({
				description?: string

				// Disable MCP endpoint for this public endpoint.
				disabled?: bool
			})

			// When false, the instance is reachable only via a registered custom domain and
			// the default <public_endpoint_id>.search.ai.cloudflare.com host returns 404.
			// Requires at least one custom domain. Defaults to true.
			// public_endpoint_params is replaced wholesale on update, so resend
			// default_domain_enabled on every update to keep the default host off —
			// omitting it resets to true.
			default_domain_enabled?: bool
			rate_limit?: close({
				period_ms?: number

				// Available values: "fixed", "sliding".
				technique?: string
				requests?:  number
			})
			enabled?: bool
			search_endpoint?: close({
				// Disable search endpoint for this public endpoint.
				disabled?: bool
			})
		})
		rewrite_query?: bool

		// Minimum similarity score a chunk must reach to be returned. Defaults to 0.4.
		score_threshold?: number
		retrieval_options?: close({
			// Metadata fields to boost search results by. Each entry specifies a metadata
			// field and an optional direction. Direction defaults to 'asc' for
			// numeric/datetime fields and 'exists' for text/boolean fields. Fields must
			// match 'timestamp' or a defined custom_metadata field.
			boost_by?: matchN(1, [close({
				// Boost direction. 'desc' = higher values rank higher (e.g. newer timestamps).
				// 'asc' = lower values rank higher. 'exists' = boost chunks that have the
				// field. 'not_exists' = boost chunks that lack the field. Optional — defaults
				// to 'asc' for numeric/datetime fields, 'exists' for text/boolean fields.
				// Available values: "asc", "desc", "exists", "not_exists".
				direction?: string

				// Metadata field name to boost by. Use 'timestamp' for document freshness, or
				// any custom_metadata field. Numeric and datetime fields support all four
				// directions (asc, desc, exists, not_exists); text/boolean fields only support
				// exists/not_exists.
				field?: string
			}), [...close({
				// Boost direction. 'desc' = higher values rank higher (e.g. newer timestamps).
				// 'asc' = lower values rank higher. 'exists' = boost chunks that have the
				// field. 'not_exists' = boost chunks that lack the field. Optional — defaults
				// to 'asc' for numeric/datetime fields, 'exists' for text/boolean fields.
				// Available values: "asc", "desc", "exists", "not_exists".
				direction?: string

				// Metadata field name to boost by. Use 'timestamp' for document freshness, or
				// any custom_metadata field. Numeric and datetime fields support all four
				// directions (asc, desc, exists, not_exists); text/boolean fields only support
				// exists/not_exists.
				field?: string
			})]])

			// Controls which documents become candidates for BM25 scoring. 'and' restricts
			// candidates to documents containing all query terms; 'or' includes any
			// document containing at least one term and ranks results according to BM25
			// relevance. When omitted on an update, the existing stored value stays
			// unchanged; when never set, search falls back to 'and'.
			// Available values: "and", "or".
			keyword_match_mode?: string
		})

		// The R2 bucket name for r2, the website URL for web-crawler, or the D1
		// database ID (UUID) for d1. A d1 instance also requires token_id, and the
		// token needs D1 Read permission. The d1 database cannot be changed after
		// creation.
		source?: string
		source_params?: close({
			// D1 source configuration. Required when creating a d1 instance and ignored for
			// other types. For d1, include_items and exclude_items match each row's item
			// key, `<id>.md`; a submitted source_params replaces both lists (an omitted
			// list is cleared), so omit source_params to keep them.
			d1?: close({
				// Read-only SELECT query run against the D1 database. It must return an `id`
				// column that uniquely identifies each row. Columns named `title` and
				// `content` set the document title and body, and up to 5 `meta_*` columns
				// become filterable custom metadata; any other column is indexed as a labelled
				// field. Every sync reads the full result, up to 100,000 rows, with the
				// instance's token, and those reads count against your D1 usage. Leading and
				// trailing whitespace is trimmed before the query is stored.
				query?: string

				// How each row is rendered into the indexed document: labelled renders the
				// title, the labelled fields, then the content; content_only renders the title
				// and content (labelled fields only when there is no content); key_value
				// renders every column as name: value; json renders every column as a JSON
				// object.
				// Available values: "labelled", "content_only", "key_value", "json".
				template?: string
			})

			// List of path patterns to exclude. Uses micromatch glob syntax: * matches
			// within a path segment, ** matches across path segments (e.g., /admin/**
			// matches /admin/users and /admin/settings/advanced). Most accounts have a
			// limit of 10 rules; contact support to raise it.
			exclude_items?:   [...string]
			prefix?:          string
			r2_jurisdiction?: string
			web_crawler?: close({
				// Options for parse_type 'discover', where Browser Run discovers URLs through
				// link following and sitemaps. Ignored for 'sitemap'.
				discover_options?: close({
					// Maximum link-follow depth from the seed URL.
					depth?: number

					// Follow links that point outside the source domain. Must stay `false` because
					// discover crawls only cover the zone you own.
					include_external_links?: bool

					// Follow links to subdomains of the source host.
					include_subdomains?: bool

					// Maximum number of pages to crawl (1-100000).
					limit?: number

					// Maximum content age in seconds to accept (0–604800).
					max_age?: number

					// Where the crawler looks for URLs: 'sitemaps' reads sitemap XML only, 'links'
					// follows page links only, 'all' does both.
					// Available values: "all", "sitemaps", "links".
					source?: string
				})

				// How the crawler finds URLs. 'sitemap' reads XML sitemaps; 'discover' follows
				// links recursively and requires the source to belong to a Verified zone on
				// this account.
				// Available values: "sitemap", "discover".
				parse_type?: string
				parse_options?: close({
					// Page load event Browser Rendering waits for before capturing content.
					// Defaults to `networkidle2` when omitted. Use `load` or `domcontentloaded`
					// for pages that keep network connections open and never reach network idle.
					// Ignored when `use_browser_rendering` is false.
					// Available values: "load", "domcontentloaded", "networkidle0", "networkidle2".
					browser_rendering_wait_until?: string

					// List of path-to-selector mappings for extracting specific content from
					// crawled pages. Each entry pairs a URL glob pattern with a CSS selector. The
					// first matching path wins. The crawler stores and indexes only the matched
					// HTML fragment. Omit the field to disable content selection; the API rejects
					// empty arrays.
					content_selector?: matchN(1, [close({
						// Glob pattern to match against the page URL path. Uses standard glob syntax: *
						// matches within a segment, ** crosses directories.
						path?: string

						// CSS selector to extract content from pages matching the path pattern.
						// Disallowed characters: ;, `, $, {, }, \. Must target a single element; if
						// multiple elements match, the crawler ignores the selector and uses the full
						// page.
						selector?: string
					}), [...close({
						// Glob pattern to match against the page URL path. Uses standard glob syntax: *
						// matches within a segment, ** crosses directories.
						path?: string

						// CSS selector to extract content from pages matching the path pattern.
						// Disallowed characters: ;, `, $, {, }, \. Must target a single element; if
						// multiple elements match, the crawler ignores the selector and uses the full
						// page.
						selector?: string
					})]])

					// Up to 5 custom HTTP headers sent with each crawl request. Names must use
					// RFC-7230 token characters, excluding spaces, colons, and control characters.
					// Values must use HTAB and printable ASCII only, excluding CR and LF.
					include_headers?: [string]: string
					include_images?: bool

					// List of specific sitemap URLs to use for crawling. Only valid when parse_type is 'sitemap'.
					specific_sitemaps?:     [...string]
					use_browser_rendering?: bool
				})
			})

			// List of path patterns to include. Uses micromatch glob syntax: * matches
			// within a path segment, ** matches across path segments (e.g., /blog/**
			// matches /blog/post and /blog/2024/post). Most accounts have a limit of 10
			// rules; contact support to raise it.
			include_items?: [...string]
		})
		status?: string

		// Interval between automatic syncs, in seconds. Allowed values: 900 (15min),
		// 1800 (30min), 3600 (1h), 7200 (2h), 14400 (4h), 21600 (6h), 43200 (12h),
		// 86400 (24h). Defaults to 86400 (24h).
		// Available values: 900, 1800, 3600, 7200, 14400, 21600, 43200, 86400.
		sync_interval?: number
		token_id?:      string

		// Source type. When omitted or null with a non-blank source, HTTP(S) URLs infer
		// web-crawler and existing R2 bucket names infer r2. A missing or blank source
		// without a type uses managed upload-only storage. d1 is never inferred; it
		// indexes the rows returned by source_params.d1.query.
		// Available values: "r2", "web-crawler", "d1".
		type?: string
	})
}
