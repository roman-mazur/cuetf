package res

cloudflare_r2_bucket: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/cloudflare_r2_bucket")
	close({
		// Cloudflare account ID that owns the R2 resource.
		account_id!: string

		// Creation timestamp.
		creation_date?: string

		// Whether destroying the bucket first deletes every object in it. Without it,
		// destroying a bucket that still has objects fails. The objects are deleted
		// permanently, by an R2 job that empties the bucket. The setting is read from
		// state, so set it to `true` and apply before you destroy the bucket. A bucket
		// with event notification rules can't be emptied. Objects protected by bucket
		// lock rules can't be deleted, and in-progress multipart uploads aren't
		// aborted, so a bucket that has any of these still can't be deleted. This
		// setting exists only in Terraform and isn't sent to the Cloudflare API.
		// Defaults to `false`.
		force_destroy?: bool

		// Name of the bucket.
		id?: string

		// Jurisdiction where objects in this bucket are guaranteed to be stored.
		// Available values: "default", "eu", "fedramp", "us".
		jurisdiction?: string

		// Location of the bucket.
		// Available values: "apac", "eeur", "enam", "weur", "wnam", "oc". Note:
		// `location` is only honored the first time a bucket with a given name is
		// created. If you delete and recreate a bucket with the same name, the
		// original bucket location will be used. It is also a best-effort, not a
		// guarantee, of bucket location.
		location?: string

		// Name of the bucket.
		name!: string

		// Storage class for newly uploaded objects, unless specified otherwise.
		// Available values: "Standard", "InfrequentAccess".
		storage_class?: string
	})
}
