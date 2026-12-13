package res

azurerm_container_connected_registry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_connected_registry")
	close({
		notification?: matchN(1, [#notification, [...#notification]])
		timeouts?:     #timeouts

		// Whether the log auditing should be enabled.
		audit_log_enabled?: bool

		// A list of IDs of Container Registry Tokens, which are meant to be used by the
		// clients to connect to the Connected Registry.
		client_token_ids?: [...string]

		// The ID of the Container Registry that this Connected Registry will reside in.
		container_registry_id!: string
		id?:                    string

		// The verbosity of the logs.
		log_level?: string

		// The mode of the Connected Registry.
		mode?: string

		// The name which should be used for this Container Connected Registry.
		name!: string

		// The ID of the parent registry. This can be either a Container Registry ID or
		// a Connected Registry ID.
		parent_registry_id?: string

		// The period of time (in form of ISO8601) for which a message is available to
		// sync before it is expired.
		sync_message_ttl?: string

		// The cron expression indicating the schedule that the Connected Registry will
		// sync with its parent.
		sync_schedule?: string

		// The ID of the Container Registry Token which is used for synchronizing the Connected Registry.
		sync_token_id!: string

		// The time window (in form of ISO8601) during which sync is enabled for each schedule occurrence.
		sync_window?: string
	})

	#notification: close({
		// The action of the artifact that wants to be subscribed for the Connected Registry.
		action!: string

		// The digest of the artifact that wants to be subscribed for the Connected Registry.
		digest?: string

		// The name of the artifact that wants to be subscribed for the Connected Registry.
		name!: string

		// The tag of the artifact that wants to be subscribed for the Connected Registry.
		tag?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
