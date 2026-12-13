package data

cloudflare_turnstile_widgets: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_turnstile_widgets")
	close({
		// Identifier
		account_id?: string

		// Direction to order widgets.
		// Available values: "asc", "desc".
		direction?: string

		// Filter widgets by field. The `name` field uses case-insensitive
		// substring matching; `sitekey` uses exact matching.
		// Format: `field:value`
		//
		// Supported fields:
		// - `name` - Filter by widget name (e.g., `filter=name:login-form`)
		// - `sitekey` - Filter by sitekey (e.g., `filter=sitekey:0x4AAA`)
		//
		// Returns 400 Bad Request if the field is unsupported or format is invalid.
		// An empty filter value returns all results.
		filter?: string

		// Max items to fetch, default: 1000
		max_items?: number

		// Field to order widgets by.
		// Available values: "id", "sitekey", "name", "created_on", "modified_on".
		order?: string

		// The items returned by the data source
		result?: matchN(1, [close({
			// If bot_fight_mode is set to `true`, Cloudflare issues computationally
			// expensive challenges in response to malicious bots (ENT only).
			bot_fight_mode?: bool

			// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
			// this setting can determine the clearance level to be set
			// Available values: "no_clearance", "jschallenge", "managed", "interactive".
			clearance_level?: string

			// When the widget was created.
			created_on?: string

			// Origin that created this widget, recorded at creation time and
			// immutable afterward. Server-derived from the create request; not
			// client-settable. Omitted from the response for widgets created
			// before this field existed.
			// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
			deployed_via?: string
			domains?:      [...string]

			// Return the Ephemeral ID in /siteverify (ENT only).
			ephemeral_id?: bool

			// Unique identifier for a Turnstile widget.
			id?: string

			// Origin of the most recent mutation (create, update, delete, or
			// secret rotation). Server-derived; not client-settable. Omitted for
			// widgets last mutated before this field existed.
			// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
			last_modified_via?: string

			// Widget Mode
			// Available values: "non-interactive", "invisible", "managed".
			mode?: string

			// When the widget was modified.
			modified_on?: string

			// Human readable widget name. Not unique. Cloudflare suggests that you
			// set this to a meaningful string to make it easier to identify your
			// widget, and where it is used.
			name?: string

			// Do not show any Cloudflare branding on the widget (ENT only).
			offlabel?: bool

			// Region where this widget can be used. This cannot be changed after creation.
			// Available values: "world", "china".
			region?: string

			// Unique identifier for a Turnstile widget.
			sitekey?: string
		}), [...close({
			// If bot_fight_mode is set to `true`, Cloudflare issues computationally
			// expensive challenges in response to malicious bots (ENT only).
			bot_fight_mode?: bool

			// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
			// this setting can determine the clearance level to be set
			// Available values: "no_clearance", "jschallenge", "managed", "interactive".
			clearance_level?: string

			// When the widget was created.
			created_on?: string

			// Origin that created this widget, recorded at creation time and
			// immutable afterward. Server-derived from the create request; not
			// client-settable. Omitted from the response for widgets created
			// before this field existed.
			// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
			deployed_via?: string
			domains?:      [...string]

			// Return the Ephemeral ID in /siteverify (ENT only).
			ephemeral_id?: bool

			// Unique identifier for a Turnstile widget.
			id?: string

			// Origin of the most recent mutation (create, update, delete, or
			// secret rotation). Server-derived; not client-settable. Omitted for
			// widgets last mutated before this field existed.
			// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
			last_modified_via?: string

			// Widget Mode
			// Available values: "non-interactive", "invisible", "managed".
			mode?: string

			// When the widget was modified.
			modified_on?: string

			// Human readable widget name. Not unique. Cloudflare suggests that you
			// set this to a meaningful string to make it easier to identify your
			// widget, and where it is used.
			name?: string

			// Do not show any Cloudflare branding on the widget (ENT only).
			offlabel?: bool

			// Region where this widget can be used. This cannot be changed after creation.
			// Available values: "world", "china".
			region?: string

			// Unique identifier for a Turnstile widget.
			sitekey?: string
		})]])
	})
}
