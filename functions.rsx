<GlobalFunctions>
  <Folder id="Sites">
    <State
      id="current_site_index"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="-1"
    />
    <State
      id="draft_sites"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="[]"
    />
    <JavascriptQuery
      id="update_sites_product"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/update_sites_product.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="init_sites_from_db"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/init_sites_from_db.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
  </Folder>
  <Folder id="Lookups">
    <SqlQueryUnified
      id="query_conditions"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_conditions_get"
      playgroundQueryUuid="556e6c8b-2788-4279-a4b7-499024907cb2"
      query={include("./lib/query_conditions.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_calibers"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_calibers_get"
      playgroundQueryUuid="07981361-e5be-41ff-a11e-390c6914f544"
      query={include("./lib/query_calibers.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_product_statuses"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_product_statuses_get"
      playgroundQueryUuid="41be41a8-52b8-4643-a089-430e5cf85fcd"
      query={include("./lib/query_product_statuses.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_suppliers"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_suppliers_get"
      playgroundQueryUuid="1c755930-2ed5-49f1-b79a-b5539af352bf"
      query={include("./lib/query_suppliers.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_categories"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_categories_get"
      playgroundQueryUuid="7f079d51-bc65-4ac7-a389-82466e9d3a1b"
      query={include("./lib/query_categories.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_models"
      cacheKeyTtl="3600"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_models_get"
      playgroundQueryUuid="8d9d99da-1530-45e0-81b6-4e984b862af1"
      query={include("./lib/query_models.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_zcalibers"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_zcalibers_get"
      playgroundQueryUuid="0e85fc61-57de-4e49-a5e0-efc607f0bce2"
      query={include("./lib/query_zcalibers.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_account_codes"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_accounting_codes_get"
      playgroundQueryUuid="585e3c47-77ed-4056-93b6-f9d17e91f687"
      query={include("./lib/query_account_codes.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_brands"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_manufacturers_get"
      playgroundQueryUuid="26e2c256-5231-4046-9dd0-755929438a24"
      query={include("./lib/query_brands.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_reorder_modes"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_reorder_modes_get"
      playgroundQueryUuid="2866daad-6cb0-4278-b784-cec7e7a8b9d4"
      query={include("./lib/query_reorder_modes.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_suggestions"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_suggestion_types_get"
      playgroundQueryUuid="e854fdc2-283e-4603-824c-ee784f54eb72"
      query={include("./lib/query_suggestions.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_item_types"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_item_types_get"
      playgroundQueryUuid="3592f564-5e87-4ed3-81d2-03068021ea9e"
      query={include("./lib/query_item_types.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.52.1"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_sites"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_sites_get"
      playgroundQueryUuid="be759876-6617-4331-bd1b-5c92b63ea910"
      query={include("./lib/query_sites.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
  </Folder>
  <SqlQueryUnified
    id="query_draft_details"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    query={include("./lib/query_draft_details.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="6a02729e"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="query_draft_sites"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="ee497f4d"
      event="success"
      method="trigger"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { onSuccess: null },
                { onFailure: null },
                { additionalScope: null },
              ],
            },
          },
        ],
      }}
      pluginId="init_draft_from_db"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="87da0993"
      event="success"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_loading"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_draft_sites"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    query={include("./lib/query_draft_sites.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="29cf3ada"
      event="success"
      method="trigger"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { onSuccess: null },
                { onFailure: null },
                { additionalScope: null },
              ],
            },
          },
        ],
      }}
      pluginId="init_sites_from_db"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_duplicates_check"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ UPC: "{{upc_code.value}}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="products_by_upc_get"
    playgroundQueryUuid="719c4c7c-4fd8-4995-9ea5-216d631b268c"
    query={include("./lib/query_duplicates_check.sql", "string")}
    queryDisabled="{{upc_code.value == null || upc_code.value.trim().length == 0}}"
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="aa66e829"
      enabled="{{query_duplicates_check.data != null && query_duplicates_check.data.BrandCode.length > 0}}"
      event="success"
      method="show"
      params={{ ordered: [] }}
      pluginId="modalUPCDuplicate"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="8ffd3b9a"
      event="success"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_validating"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="20238803"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_validating"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_draft_create"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { InsuranceLiabilityCode: "{{ draft.value.InsuranceLiabilityCode }}" },
        {
          SupplierCasePackQuantity: "{{draft.value.SupplierCasePackQuantity}}",
        },
        { ProductStatus: "{{draft.value.ProductStatus}}" },
        { AccountingCode: "{{draft.value.AccountingCode}}" },
        { FreightPercent: "{{draft.value.FreightPercent}}" },
        { Priority: "{{draft.value.Priority}}" },
        { MSRP: "{{draft.value.MSRP}}" },
        { DLXLineNo: "{{draft.value.DLXLineNo}}" },
        { ParentID: "{{draft.value.ParentID}}" },
        { Width: "{{draft.value.Width}}" },
        { Length: "{{draft.value.Length}}" },
        { DLXPartUnit: "EA" },
        { Height: "{{draft.value.Height}}" },
        { PriceList: "{{draft.value.PriceList}}" },
        { Brand: "{{draft.value.Brand}}" },
        { ProductType: "{{draft.value.ProductType}}" },
        { IsHazmat: "{{draft.value.IsHazmat}}" },
        { ECCN: "{{draft.value.ECCN}}" },
        { SpecialOrderWeeks: "{{draft.value.SpecialOrderWeeks}}" },
        { FBAProduct: "{{draft.value.FBAProduct}}" },
        { CasePackUOM: "EA" },
        { ProductSubType: "{{draft.value.ProductSubType}}" },
        { MPN: "{{draft.value.MPN}}" },
        {
          SupplierInsuranceLiabilityCode:
            "{{draft.value.InsuranceLiabilityCode}}",
        },
        { ItemType: "{{draft.value.ItemType}}" },
        { IsImported: "{{draft.value.IsImported}}" },
        { DistributionZone: "{{draft.value.DistributionZone}}" },
        { DLXBarcode: "{{draft.value.DLXBarcode}}" },
        { AmazonOnly: "{{draft.value.AmazonOnly}}" },
        { Currency: "{{draft.value.Currency}}" },
        { PackStockConv: "{{draft.value.PackStockConv}}" },
        { ETA: "{{draft.value.ETA}}" },
        { IssuePack: "{{draft.value.IssuePack}}" },
        { CountryOfOrigin: "{{draft.value.CountryOfOrigin}}" },
        { Buyer: "{{draft.value.Buyer}}" },
        { AssemblyTime: "{{ draft.value.AssemblyTime }}" },
        { Caliber: "{{draft.value.Caliber}}" },
        { BrandCode: "{{draft.value.SoldOn}}" },
        { AVPrice: "{{draft.value.AVPrice}}" },
        { SupplierNumber: "{{draft.value.SupplierNumber}}" },
        { DimensionalUnit: "{{draft.value.DimensionalUnit}}" },
        { WAOnly: "{{draft.value.WAOnly}}" },
        { ItemModel: "{{draft.value.ItemModel}}" },
        { Description2: "{{draft.value.Description2}}" },
        { HTC: "{{draft.value.HTC}}" },
        { LandedCost: "{{draft.value.LandedCost}}" },
        { SAGEOnly: "{{ draft.value.SAGEOnly }}" },
        { IsCouponAllowed: "{{draft.value.IsCouponAllowed}}" },
        { HazMatUN: "{{draft.value.HazMatUN}}" },
        { CustomsDutyRate: "{{draft.value.CustomsDutyRate}}" },
        { Weight: "{{draft.value.Weight}}" },
        { SellingPrice: "{{draft.value.SellingPrice}}" },
        { Condition: "{{draft.value.Condition}}" },
        { BarcodeX3: "{{draft.value.BarcodeX3}}" },
        { WeightUOM: "{{draft.value.WeightUOM}}" },
        { SalesChannels: "{{ draft.value.SalesChannels }}" },
        { ITAR: "{{draft.value.ITAR}}" },
        { ProductCode: "{{draft.value.ProductCode}}" },
        { Description: "{{draft.value.Description}}" },
        { ProductSites: "{{ JSON.stringify(draft.value.Sites) }}" },
        { Category: "{{draft.value.Category}}" },
        { CreatedBy: "{{ current_user.fullName }}" },
        { CanadaAdmissible: "{{draft.value.CanadaAdmissible}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_draft_create"
    playgroundQueryUuid="743a1030-cfea-4430-be59-7c8f4cbc8f99"
    query={include("./lib/query_draft_create.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="3c6dbd12"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                { duration: "10" },
                { title: "Draft not saved" },
                { description: "{{query_draft_create.error}}" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_draft_update"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { InsuranceLiabilityCode: "{{ draft.value.InsuranceLiabilityCode }}" },
        {
          SupplierCasePackQuantity: "{{draft.value.SupplierCasePackQuantity}}",
        },
        { ProductStatus: "{{draft.value.ProductStatus}}" },
        { AccountingCode: "{{draft.value.AccountingCode}}" },
        { FreightPercent: "{{draft.value.FreightPercent}}" },
        { Priority: "{{draft.value.Priority}}" },
        { MSRP: "{{draft.value.MSRP}}" },
        { DLXLineNo: "{{draft.value.DLXLineNo}}" },
        { ParentID: "{{draft.value.ParentID}}" },
        { Width: "{{draft.value.Width}}" },
        { Length: "{{draft.value.Length}}" },
        { DLXPartUnit: "EA" },
        { Height: "{{draft.value.Height}}" },
        { PriceList: "{{draft.value.PriceList}}" },
        { Brand: "{{draft.value.Brand}}" },
        { ProductType: "{{draft.value.ProductType}}" },
        { IsHazmat: "{{draft.value.IsHazmat}}" },
        { ECCN: "{{draft.value.ECCN}}" },
        { SpecialOrderWeeks: "{{draft.value.SpecialOrderWeeks}}" },
        { FBAProduct: "{{draft.value.FBAProduct}}" },
        { CasePackUOM: "EA" },
        { ProductSubType: "{{draft.value.ProductSubType}}" },
        { ChangedBy: "{{ current_user.fullName }}" },
        { MPN: "{{draft.value.MPN}}" },
        {
          SupplierInsuranceLiabilityCode:
            "{{draft.value.InsuranceLiabilityCode}}",
        },
        { ItemType: "{{draft.value.ItemType}}" },
        { ProductDraftID: "{{draft.value.ProductDraftID}}" },
        { IsImported: "{{draft.value.IsImported}}" },
        {
          ChangedDateTime: "{{ moment().utc().format('YYYY-MM-DD HH:mm:ss') }}",
        },
        { DistributionZone: "{{draft.value.DistributionZone}}" },
        { DLXBarcode: "{{draft.value.DLXBarcode}}" },
        { AmazonOnly: "{{draft.value.AmazonOnly}}" },
        { Currency: "{{draft.value.Currency}}" },
        { PackStockConv: "{{draft.value.PackStockConv}}" },
        { ETA: "{{draft.value.ETA}}" },
        { IssuePack: "{{draft.value.IssuePack}}" },
        { CountryOfOrigin: "{{draft.value.CountryOfOrigin}}" },
        { Buyer: "{{draft.value.Buyer}}" },
        { AssemblyTime: "{{ draft.value.AssemblyTime }}" },
        { Caliber: "{{draft.value.Caliber}}" },
        { BrandCode: "{{draft.value.SoldOn}}" },
        { AVPrice: "{{draft.value.AVPrice}}" },
        { SupplierNumber: "{{draft.value.SupplierNumber}}" },
        { DimensionalUnit: "{{draft.value.DimensionalUnit}}" },
        { WAOnly: "{{draft.value.WAOnly}}" },
        { ItemModel: "{{draft.value.ItemModel}}" },
        { Description2: "{{draft.value.Description2}}" },
        { HTC: "{{draft.value.HTC}}" },
        { LandedCost: "{{draft.value.LandedCost}}" },
        { SAGEOnly: "{{ draft.value.SAGEOnly }}" },
        { IsCouponAllowed: "{{draft.value.IsCouponAllowed}}" },
        { HazMatUN: "{{draft.value.HazMatUN}}" },
        { CustomsDutyRate: "{{draft.value.CustomsDutyRate}}" },
        { Weight: "{{draft.value.Weight}}" },
        { SellingPrice: "{{draft.value.SellingPrice}}" },
        { Condition: "{{draft.value.Condition}}" },
        { BarcodeX3: "{{draft.value.BarcodeX3}}" },
        { WeightUOM: "{{draft.value.WeightUOM}}" },
        { SalesChannels: "{{ draft.value.SalesChannels }}" },
        { ITAR: "{{draft.value.ITAR}}" },
        { ProductCode: "{{draft.value.ProductCode}}" },
        { Description: "{{draft.value.Description}}" },
        { ProductSites: "{{ JSON.stringify(draft.value.Sites) }}" },
        { Category: "{{draft.value.Category}}" },
        { CanadaAdmissible: "{{draft.value.CanadaAdmissible}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_draft_update"
    playgroundQueryUuid="27250d76-f91d-4f84-b8b8-286265843d82"
    query={include("./lib/query_draft_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  />
  <SqlTransformQuery
    id="refresh_lookups"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    query={include("./lib/refresh_lookups.sql", "string")}
    resourceName="SQL Transforms"
    resourceTypeOverride=""
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="c3d70623"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: "query_account_codes.invalidateCache();\nquery_brands.invalidateCache();\nquery_calibers.invalidateCache();\nquery_categories.invalidateCache();\nquery_conditions.invalidateCache();\nquery_item_types.invalidateCache();\nquery_models.invalidateCache();\nquery_product_statuses.invalidateCache();\nquery_reorder_modes.invalidateCache();\nquery_suggestions.invalidateCache();\nquery_suppliers.invalidateCache();\nquery_zcalibers.invalidateCache();\nquery_account_codes.trigger();\nquery_brands.trigger();\nquery_calibers.trigger();\nquery_categories.trigger();\nquery_conditions.trigger();\nquery_item_types.trigger();\nquery_models.trigger();\nquery_product_statuses.trigger();\nquery_reorder_modes.trigger();\nquery_suggestions.trigger();\nquery_suppliers.trigger();\nquery_zcalibers.trigger();\n",
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </SqlTransformQuery>
  <State
    id="draftID"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ urlparams != null && urlparams.draftId != undefined ? urlparams.draftId : -1 }}"
  />
  <State
    id="dlx_barcode_value"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
  />
  <State
    id="current_state"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ draft.value.State }}"
  />
  <State
    id="draft"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <State
    id="upc_code"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <State
    id="is_validating"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="false"
  />
  <State
    id="is_loading"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="false"
  />
  <State
    id="is_sage_only"
    value="{{ localStorage.values.draft != undefined && localStorage.values.draft.SAGEOnly != undefined ? localStorage.values.draft.SAGEOnly : (urlparams.sageOnly != undefined && urlparams.sageOnly == true ? true : false) }}"
  />
  <JavascriptQuery
    id="init_draft"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/init_draft.js", "string")}
    resourceName="JavascriptQuery"
    runWhenPageLoads={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="init_draft_from_db"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/init_draft_from_db.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="update_draft_from_ui"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/update_draft_from_ui.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="duplicate_draft"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/duplicate_draft.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
</GlobalFunctions>
