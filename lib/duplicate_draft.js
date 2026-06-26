// Properties you want to retain:
const retainKeys = ["Category", "Brand", "X3YBrandCode", "SupplierNumber", "SupplierCasePackQuantity", "IsSpecialOrder", "Buyer", "CountryOfOrigin", "HTC", "InsuranceLiabilityCode", "IsImported", "CustomsDutyRate", "FreightPercent", "LandedCost", "ProductType", "ProductSubType", "ParentID", "SAGEOnly", "Sites"];

// Build new object:
const d = Object.keys(draft.value).reduce((product, key) => {
  product[key] = retainKeys.includes(key) ? draft.value[key] : null;
  return product;
}, {});

d.isDuplicated = true;


/*
d.DistributionZone = "P";
d.Condition = "NEW";
d.Currency = "USD";
d.IsHazmat = "1";
d.WeightUOM = "LB";
*/
/*
let d = {}; //draft.value;
// update from UI components
d.Category = draft.value.Category;
d.CategoryDisplay = category.selectedLabel;
d.ExternalCategoryID = category.selectedItem != null ? category.selectedItem.ExternalCategoryID : null;
d.Brand = draft.value.Brand;
d.BrandDisplay = brand.selectedLabel;
d.X3YBrandCode = draft.value.X3YBrandCode;
d.SupplierNumber = draft.value.SupplierNumber;
d.SupplierNumberDisplay = supplier_no.selectedLabel;
d.SupplierCasePackQuantity = draft.value.SupplierCasePackQuantity;
d.Buyer = draft.value.Buyer;
d.CountryOfOrigin = draft.value.CountryOfOrigin;
d.HTC = draft.value.HTC;
d.InsuranceLiabilityCode = draft.value.InsuranceLiabilityCode;
d.IsImported = draft.value.IsImported;
d.CustomsDutyRate = draft.value.CustomsDutyRate;
d.FreightPercent = draft.value.FreightPercent;
d.LandedCost = draft.value.LandedCost;
d.ProductType = draft.value.ProductType;
d.ProductSubType = draft.value.ProductSubType;
d.ParentID = draft.value.ParentID;
*/
d.State = "Draft";

// defaults for sites
/*var sites = [];
if (draft.value.Sites != null && draft.value.Sites.findIndex(e => e.site_code == "UT01") >= 0) {
  const ut01 = draft.value.Sites.find(e => e.site_code == "UT01");
  const reorder_display = query_reorder_modes.dataArray[0].SageDescription[query_reorder_modes.dataArray[0].SageCode.indexOf(ut01.reorder_mode)];
  const suggestion_display = query_suggestions.dataArray[0].SageDescription[query_suggestions.dataArray[0].SageCode.indexOf(ut01.suggestion_type)];

  const forced_ut1_site = {
    site_code: ut01.site_code, 
    product_code: draft.value.ProductCode, 
    buyer: null, 
    abc_class: ut01.abc_class, 
    suggestion_type: ut01.suggestion_type, 
    suggestion_type_display: suggestion_display, 
    eoq: ut01.eoq, 
    max_stock: ut01.max_stock, 
    safety_stock: ut01.safety_stock, 
    reorder_threshold: ut01.reorder_threshold, 
    reorder_mode: ut01.reorder_mode, 
    reorder_mode_display: reorder_display, 
    default_location: "", 
    default_location_code: "STOCK", 
    default_location2: "", 
    default_location_code2: "STOCK", 
    default_location3: "", 
    default_location_code3: "*", 
    ret_location: "", 
    ret_location_code: ""};
  
  sites.push(forced_ut1_site);
  d.Sites = sites;
  draft_sites.setValue(sites);

}*/
/*
if (draft.value.Sites != null && draft.value.Sites.length > 0) { 
  sites = draft.value.Sites.map(s => { return {
    site_code: s.site_code,
    product_code: draft.value.ProductCode,
    abc_class: s.abc_class,
    suggestion_type: s.suggestion_type,
    safety_stock: s.safety_stock,
    reorder_threshold: s.reorder_threshold,
    max_stock: s.max_stock,
    eoq: s.eoq
  }}); 
}
*/

/// DO NOT TOUCH SITES - they are carried over from old to new draft 
//await init_sites_from_db.trigger();
//var sites = draft_sites.value;
//sites.forEach((s) => {s.buyer = null});
//draft_sites.setValue(sites);
//console.log(sites);
//d.Sites = sites;

draft.setValue(d);
console.log(d);
draftID.setValue(-1);

//draft.setValue(query_draft_details.data); // JSON.stringify());
//localStorage.clear();
// TODO: implement storing drafts as array and loading by uuid from url params

await localStorage.setValue("draft", d);
await localStorage.setValue("draftID", -1);
localStorage.setValue("isValidStep1", undefined);
localStorage.setValue("isValidStep2", undefined);
localStorage.setValue("isValidStep3", undefined);
localStorage.setValue("isValidStep4", undefined);

utils.showNotification({title: "Product has been duplicated into a New Draft", notificationType: "success"});