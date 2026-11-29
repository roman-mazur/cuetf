package res

import "list"

aws_elb: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_elb")
	close({
		access_logs?:  matchN(1, [#access_logs, list.MaxItems(1) & [...#access_logs]])
		health_check?: matchN(1, [#health_check, list.MaxItems(1) & [...#health_check]])
		listener!:     matchN(1, [#listener, list.MinItems(1) & [...#listener]])
		timeouts?:     #timeouts
		arn?:          string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                      string
		availability_zones?:          [...string]
		connection_draining?:         bool
		connection_draining_timeout?: number
		cross_zone_load_balancing?:   bool
		desync_mitigation_mode?:      string
		dns_name?:                    string
		id?:                          string
		idle_timeout?:                number
		instances?:                   [...string]
		internal?:                    bool
		name?:                        string
		name_prefix?:                 string
		security_groups?:             [...string]
		source_security_group?:       string
		source_security_group_id?:    string
		subnets?:                     [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		zone_id?: string
	})

	#access_logs: close({
		bucket!:        string
		bucket_prefix?: string
		enabled?:       bool
		interval?:      number
	})

	#health_check: close({
		healthy_threshold!:   number
		interval!:            number
		target!:              string
		timeout!:             number
		unhealthy_threshold!: number
	})

	#listener: close({
		instance_port!:      number
		instance_protocol!:  string
		lb_port!:            number
		lb_protocol!:        string
		ssl_certificate_id?: string
	})

	#timeouts: close({
		create?: string
		update?: string
	})
}
