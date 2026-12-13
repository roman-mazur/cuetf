package res

azurerm_lb_probe: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_probe")
	close({
		timeouts?: #timeouts
		id?:       string

		// The interval, in seconds between probes to the backend endpoint for health status.
		interval_in_seconds?: number

		// The ID of the LoadBalancer in which to create the Probe.
		loadbalancer_id!:     string
		load_balancer_rules?: [...string]

		// The name of the Probe.
		name!: string

		// How new connections are handled by the load balancer when all backend instances are probed down.
		no_healthy_backends_behavior?: string

		// The number of failed probe attempts after which the backend endpoint is
		// removed from rotation. NumberOfProbes multiplied by intervalInSeconds value
		// must be greater or equal to 10. Endpoints are returned to rotation when at
		// least one probe is successful.
		number_of_probes?: number

		// Port on which the Probe queries the backend endpoint.
		port!: number

		// The number of consecutive successful or failed probes that allow or deny
		// traffic to this endpoint.
		probe_threshold?: number

		// The protocol of the end point. If TCP is specified, a received ACK is
		// required for the probe to be successful. If HTTP is specified, a 200 OK
		// response from the specified URI is required for the probe to be successful.
		protocol?: string

		// The URI used for requesting health status from the backend endpoint.
		// Otherwise, it is not allowed.
		request_path?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
