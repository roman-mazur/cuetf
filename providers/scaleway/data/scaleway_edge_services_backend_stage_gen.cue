package data

scaleway_edge_services_backend_stage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/scaleway_edge_services_backend_stage")
	close({
		// The ID of the backend stage
		backend_stage_id?: string

		// Filter by S3 bucket name
		bucket_name?: string

		// Filter by S3 bucket region
		bucket_region?: string

		// The Scaleway Serverless Container backend linked to the backend stage
		container_backend_config?: [...close({
			container_id?: string
			region?:       string
		})]

		// The date and time of the creation of the backend stage
		created_at?: string

		// The Scaleway Serverless Function backend linked to the backend stage
		function_backend_config?: [...close({
			function_id?: string
			region?:      string
		})]
		id?: string

		// The Scaleway Load Balancer origin linked to the backend stage
		lb_backend_config?: [...close({
			health_check_mode?: string
			lb_config?: [...close({
				domain_name?:   string
				frontend_id?:   string
				has_websocket?: bool
				id?:            string
				is_ssl?:        bool
				zone?:          string
			})]
		})]

		// Filter by Load Balancer ID
		lb_id?: string

		// The ID of the pipeline
		pipeline_id?: string

		// The project_id you want to attach the resource to
		project_id?: string

		// The Scaleway Object Storage origin bucket (S3) linked to the backend stage
		s3_backend_config?: [...close({
			bucket_name?:   string
			bucket_region?: string
			is_website?:    bool
		})]

		// The date and time of the last update of the backend stage
		updated_at?: string
	})
}
