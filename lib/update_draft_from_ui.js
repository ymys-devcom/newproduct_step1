const isEstimatedCostChanged = draft.value.PriceList == null || draft.value.PriceList != list_price.value;
  
let d = draft.value;
// update from UI components
d.DistributionZone = distribution_zone.value;
d.ItemType = item_type.value;
d.ItemTypeDescription = item_type.selectedLabel;
d.AssemblyTime = assembly_time.value;
d.FBAProduct = fba_product.value;
d.AmazonOnly = amazon_only.value;
d.ProductCode = product_code.value.toUpperCase().trim();
d.Category = category.value;
d.CategoryDisplay = category.selectedLabel;
d.ExternalCategoryID = category.selectedItem != null ? category.selectedItem.ExternalCategoryID : null;
d.Description = description1.value.trim();
d.Description2 = description2.value.trim();
d.ItemModel = item_model.value;
d.ItemModelDisplay = item_model.selectedItem != null ? item_model.selectedLabel : item_model.value;
d.Caliber = caliber.value;
d.CaliberDisplay = caliber.selectedLabel;
d.Brand = brand.value;
d.BrandDisplay = brand.selectedLabel;
d.X3YBrandCode = brand.selectedItem != null && brand.selectedItem.X3YBrandCode != null ? brand.selectedItem.X3YBrandCode.toUpperCase() : null;
d.MPN = mfr_part_number.value.trim();
d.SupplierNumber = supplier_no.value;
d.SupplierNumberDisplay = supplier_no.selectedLabel;
d.SupplierCasePackQuantity = supplier_pack_qty.value;
d.PackStockConv = supplier_pack_qty.value;
d.CasePackUOM = supplier_pack_qty_uom.value;
d.ProductStatus = status.value;
d.ProductStatusDisplay = status.selectedLabel;
d.Condition = condition.value;
d.ConditionDisplay = condition.selectedLabel;
d.BarcodeX3 = upc_barcode.value.trim();
d.AccountingCode = account_code.value;
d.AccountingCodeDisplay = account_code.selectedLabel;
d.PriceList = list_price.value;
d.Currency = list_price_currency.value; 

if (d.State === undefined || d.State === null) {
  d.State = "Draft";
}

if (d.isDuplicated != true) { // do not reset defaults for a duplicated product
    
  // defaults for sites
  var sites = draft.value.Sites;
  if (sites == null) { sites = [] }
  
  var abc_value = "3"; //*draft.value.ItemType == "CBOM" ||*/ draft.value.ItemType == "PBOM" ? "4" : "3";
  var reorder_value = draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM" ? "1" : "4";
  var suggestion_value = draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM" ? "1" : "2";
  var reorder_display = query_reorder_modes.dataArray[0].SageDescription[query_reorder_modes.dataArray[0].SageCode.indexOf(reorder_value)];
  var suggestion_display = query_suggestions.dataArray[0].SageDescription[query_suggestions.dataArray[0].SageCode.indexOf(suggestion_value)];
  
  // always add OH01 site as default
  if (sites.length == 0) {
    // defaults
    var d_loc = "*";
    var d_loc_type = "LANE";
    var r_loc = "";
    var r_loc_type = "";
    
    // overrrides
    if (draft.value.ItemType == 'MAN') {
      d_loc = "LANE01";
      r_loc = "RECV02";
      r_loc_type = "RECV";
    } else if (draft.value.ItemType == 'PBOM') {
      d_loc = "WCA004";
      d_loc_type = "WC";
      r_loc = "RECV02";
      r_loc_type = "RECV";
    }
  
    const forced_oh1_site = {site_code: "OH01", product_code: draft.value.ProductCode, buyer: draft.value.Buyer, abc_class: abc_value, suggestion_type: suggestion_value, suggestion_type_display: suggestion_display, eoq: null, max_stock: null, safety_stock: null, reorder_threshold: null, reorder_mode: reorder_value, reorder_mode_display: reorder_display, default_location: d_loc, default_location_code: d_loc_type, default_location2: "*", default_location_code2: "BACK2", default_location3: "*", default_location_code3: "STOC2", ret_location: r_loc, ret_location_code: r_loc_type};
  
    sites.push(forced_oh1_site);
    d.Sites = sites;
    draft_sites.setValue(sites);
  }
  
  // default UT01 for Estimated Cost <= 350
  if (draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" && isEstimatedCostChanged && d.PriceList <= 350 && draft.value.ExternalCategoryID != 3020 && sites.findIndex((element) => element.site_code == "UT01") == -1) {  
  
    const forced_ut1_site = {site_code: "UT01", product_code: draft.value.ProductCode, buyer: draft.value.Buyer, abc_class: abc_value, suggestion_type: suggestion_value, suggestion_type_display: suggestion_display, eoq: null, max_stock: null, safety_stock: null, reorder_threshold: null, reorder_mode: reorder_value, reorder_mode_display: reorder_display, default_location: "", default_location_code: "STOCK", default_location2: "", default_location_code2: "STOCK", default_location3: "", default_location_code3: "*", ret_location: "", ret_location_code: ""};
    
    sites.push(forced_ut1_site);
    d.Sites = sites;
    draft_sites.setValue(sites);
  
  }
  
  // default AM01 for FBA = Yes
  if (d.FBAProduct == 1 && sites.findIndex((element) => element.site_code == "AM01") == -1) {  
    abc_value = "4"; // forced Class D for AM01
    suggestion_value = "4"; // forced Intersite for AM01
    reorder_display = query_reorder_modes.dataArray[0].SageDescription[query_reorder_modes.dataArray[0].SageCode.indexOf(reorder_value)];
    suggestion_display = query_suggestions.dataArray[0].SageDescription[query_suggestions.dataArray[0].SageCode.indexOf(suggestion_value)];
  
    const forced_am1_site = {site_code: "AM01", product_code: draft.value.ProductCode, buyer: draft.value.Buyer, abc_class: abc_value, suggestion_type: suggestion_value, suggestion_type_display: suggestion_display, eoq: null, max_stock: null, safety_stock: null, reorder_threshold: null, reorder_mode: reorder_value, reorder_mode_display: reorder_display, default_location: "", default_location_code: "*", default_location2: "", default_location_code2: "*", default_location3: "", default_location_code3: "*", ret_location: "", ret_location_code: ""};
    
    sites.push(forced_am1_site);
    d.Sites = sites;
    draft_sites.setValue(sites);
  
  }

}
  
draft.setValue(d);
console.log(draft.value);
//draft.setValue(query_draft_details.data); // JSON.stringify());
//localStorage.clear();
// TODO: implement storing drafts as array and loading by uuid from url params

await localStorage.setValue("draft", d);
await localStorage.setValue("draftID", draftID.value);

if (draftID.value > 0) {
  await query_draft_update.trigger();
} else if (d.ProductCode.trim().length > 0) {
  await query_draft_create.trigger({ 
    onSuccess: function(data) {
      //console.log("data: ", data);
      d.ProductDraftID = data.product_draft_id[0];
      draftID.setValue(d.ProductDraftID);
      draft.setValue(d);
      localStorage.setValue("draft", d);
      localStorage.setValue("draftID", d.ProductDraftID);
    },
    onFailure: function (error) {
      if (query_draft_create.error != null) {
        console.log("err: ", error);
        //console.log("message: ", JSON.parse(error));
      }
    }
  });
}

//console.log(localStorage.values.draft);
