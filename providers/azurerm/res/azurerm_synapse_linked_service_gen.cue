package res

import "list"

azurerm_synapse_linked_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_linked_service")
	close({
		integration_runtime?: matchN(1, [#integration_runtime, list.MaxItems(1) & [...#integration_runtime]])
		timeouts?:            #timeouts

		// A map of additional properties to associate with the Synapse Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Synapse Linked Service.
		annotations?: [...string]

		// The description for the Synapse Linked Service.
		description?: string
		id?:          string

		// The name which should be used for this Synapse Linked Service.
		name!: string

		// A map of parameters to associate with the Synapse Linked Service.
		parameters?: [string]: string

		// The Synapse Workspace ID in which to associate the Linked Service with.
		synapse_workspace_id!: string

		// The type of data stores that will be connected to Synapse. `AzureBlobFS`,
		// `AzureBlobStorage`, `AzureDataExplorer`, `AzureDataLakeAnalytics`,
		// `AzureDataLakeStore`, `AzureDatabricks`, `AzureDatabricksDeltaLake`,
		// `AzureFileStorage`, `AzureFunction`, `AzureKeyVault`, `AzureML`,
		// `AzureMLService`, `AzureMariaDB`, `AzureMySql`, `AzurePostgreSql`,
		// `AzureSqlDW`, `AzureSqlDatabase`, `AzureSqlMI`, `AzureSearch`,
		// `AzureStorage`, `AzureTableStorage`, `Cassandra`,
		// `CommonDataServiceForApps`, `Concur`, `CosmosDb`, `CosmosDbMongoDbApi`,
		// `Couchbase`, `CustomDataSource`, `Db2`, `Drill`, `Dynamics`, `DynamicsAX`,
		// `DynamicsCrm`, `Eloqua`, `FileServer`, `FtpServer`, `GoogleAdWords`,
		// `GoogleBigQuery`, `GoogleCloudStorage`, `Greenplum`, `HBase`, `HDInsight`,
		// `HDInsightOnDemand`, `HttpServer`, `Hdfs`, `Hive`, `Hubspot`, `Impala`,
		// `Informix`, `Jira`, `LinkedService`, `Magento`, `MariaDB`, `Marketo`,
		// `MicrosoftAccess`, `MongoDb`, `MongoDbAtlas`, `MongoDbV2`, `MySql`,
		// `Netezza`, `OData`, `Odbc`, `Office365`, `Oracle`, `OracleServiceCloud`,
		// `Paypal`, `Phoenix`, `PostgreSql`, `Presto`, `QuickBooks`, `Responsys`,
		// `RestService`, `SqlServer`, `Salesforce`, `SalesforceMarketingCloud`,
		// `SalesforceServiceCloud`, `SapBW`, `SapCloudForCustomer`, `SapEcc`,
		// `SapHana`, `SapOpenHub`, `SapTable`, `ServiceNow`, `Sftp`,
		// `SharePointOnlineList`, `Shopify`, `Snowflake`, `Spark`, `Square`, `Sybase`,
		// `Teradata`, `Vertica`, `Web`, `Xero`, `Zoho`.
		type!: string

		// A JSON object that contains the properties of the Synapse Linked Service.
		type_properties_json!: string
	})

	#integration_runtime: close({
		// The integration runtime reference to associate with the Synapse Linked Service.
		name!: string

		// A map of parameters to associate with the integration runtime.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
