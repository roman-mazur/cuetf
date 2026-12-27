package res

scaleway_audit_trail_trail: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_audit_trail_trail")
	close({
		// The Cockpit destination of the Audit Trail events. When the block is set,
		// Audit Trail events are pushed to Cockpit in the targeted project.
		cockpit!: close({
			// The ID of the target project to which Audit Trail events are forwarded.
			target_project_id!: string
		})

		// The ID of the trail, in the `{region}/{organization_id}` format.
		id?: string

		// The organization ID. If not provided, the default organization configured in
		// the provider is used.
		organization_id?: string

		// The region used to access the API. The trail is an organization-level
		// resource and is not scoped to a region.
		region?: string
	})
}
