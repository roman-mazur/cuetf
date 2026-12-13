package res

cloudflare_queue_consumer: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/cloudflare_queue_consumer")
	close({
		// A Resource identifier.
		account_id!: string

		// A Resource identifier.
		consumer_id?:       string
		created_on?:        string
		dead_letter_queue?: string

		// A Resource identifier.
		id?: string

		// A Resource identifier.
		queue_id!:   string
		queue_name?: string

		// For `type: worker`: Name of a Worker
		script_name?: string
		settings?: close({
			// The maximum number of messages to include in a batch.
			batch_size?: number
			email?: matchN(1, [close({
				// The email address.
				id!: string
			}), [...close({
				// The email address.
				id!: string
			})]])

			// Maximum number of concurrent consumers that may consume from this Queue. Set
			// to `null` to automatically opt in to the platform's maximum (recommended).
			max_concurrency?: number

			// PagerDuty notification destinations.
			pagerduty?: matchN(1, [close({
				// UUID.
				id!: string
			}), [...close({
				// UUID.
				id!: string
			})]])

			// The maximum number of retries
			max_retries?: number

			// Webhook notification destinations.
			webhooks?: matchN(1, [close({
				// UUID.
				id!: string
			}), [...close({
				// UUID.
				id!: string
			})]])

			// The number of milliseconds to wait for a batch to fill up before attempting to deliver it
			max_wait_time_ms?: number

			// The number of seconds to delay before making the message available for another attempt.
			retry_delay?: number

			// The number of milliseconds that a message is exclusively leased. After the
			// timeout, the message becomes available for another attempt.
			visibility_timeout_ms?: number
		})

		// Available values: "worker", "http_pull", "notification".
		type!: string
	})
}
