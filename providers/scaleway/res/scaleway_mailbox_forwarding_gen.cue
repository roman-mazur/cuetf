package res

scaleway_mailbox_forwarding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_mailbox_forwarding")
	close({
		// Date and time of forwarding rule creation (RFC 3339 format)
		created_at?: string

		// Destination email address. Must differ from the mailbox's own address. Can be updated in place.
		email!: string

		// ID of the mailbox forwarding rule
		id?: string

		// ID of the mailbox for which to create the forwarding rule
		mailbox_id!: string

		// Forwarding rule status (provisioning, ready, updating, deleting, …)
		status?: string

		// Date and time of last update (RFC 3339 format)
		updated_at?: string
	})
}
