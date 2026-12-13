package data

cloudflare_security_txt: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_security_txt")
	close({
		// Link(s) to a page where security researchers are recognised for their reports.
		acknowledgments?: [...string]

		// Canonical URI where the security.txt file is located.
		canonical?: [...string]

		// Methods that researchers should use for reporting vulnerabilities. Can be a
		// URI for an email address, phone number, or URL.
		contact?: [...string]

		// Whether or not to serve the security.txt file in this zone. If false,
		// security.txt requests will pass through to the origin server.
		enabled?: bool

		// URI(s) pointing to a location where an encryption key that researchers should
		// use for encrypted communications can be retrieved. The key itself must not
		// appear in this field.
		encryption?: [...string]

		// RFC3339-formatted date and time string indicating the time that, after which,
		// the contents of the security.txt file should be considered stale. It is
		// recommended that this value is less than a year into the future.
		expires?: string

		// Link(s) to any security-related job positions.
		hiring?: [...string]

		// Identifier.
		id?: string

		// Link(s) to where a vulnerability disclosure policy is located.
		policy?: [...string]

		// Comma-separated list of natural languages that are preferred when submitting
		// security reports. Language codes should be as defined in RFC5646.
		preferred_languages?: string

		// Identifier.
		zone_id!: string
	})
}
