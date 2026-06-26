var sites = draft_sites.value;
for (let i = 0; i < sites.length; i++){
  sites[i].product_code = product_code.value;
}
draft_sites.setValue(sites);
