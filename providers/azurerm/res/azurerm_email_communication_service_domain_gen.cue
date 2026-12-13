package res

azurerm_email_communication_service_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_email_communication_service_domain")
	close({
		timeouts?: #timeouts

		// Describes how a Domains resource is being managed.
		domain_management!: string

		// The resource ID of the Email Communication Service where the Domain belongs to.
		email_service_id!: string

		// P2 sender domain that is displayed to the email recipients [RFC 5322].
		from_sender_domain?: string
		id?:                 string

		// P1 sender domain that is present on the email envelope [RFC 5321].
		mail_from_sender_domain?: string

		// The name of the Email Communication Service resource. If `domain_management`
		// is `AzureManaged`, the name must be `AzureManagedDomain`.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether user engagement tracking is enabled or disabled.
		user_engagement_tracking_enabled?: bool
		verification_records?: [...close({
			dkim?: [...close({
				name?:  string
				ttl?:   number
				type?:  string
				value?: string
			})]
			dkim2?: [...close({
				name?:  string
				ttl?:   number
				type?:  string
				value?: string
			})]
			dmarc?: [...close({
				name?:  string
				ttl?:   number
				type?:  string
				value?: string
			})]
			domain?: [...close({
				name?:  string
				ttl?:   number
				type?:  string
				value?: string
			})]
			spf?: [...close({
				name?:  string
				ttl?:   number
				type?:  string
				value?: string
			})]
		})]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
