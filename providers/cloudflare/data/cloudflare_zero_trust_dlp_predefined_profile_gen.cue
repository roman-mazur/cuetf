package data

cloudflare_zero_trust_dlp_predefined_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_zero_trust_dlp_predefined_profile")
	close({
		account_id?:           string
		ai_context_enabled?:   bool
		allowed_match_count?:  number
		confidence_threshold?: string

		// Entries to enable for this predefined profile. Any entries not provided will be disabled.
		enabled_entries?: [...string]
		id?:              string

		// The name of the predefined profile.
		name?:        string
		ocr_enabled?: bool

		// Whether this profile can be accessed by anyone.
		open_access?: bool
		profile_id!:  string
	})
}
