//console.log(id);
//console.log(uuid.validate(id));
//console.log(uuid.validate(-1));

if (urlparams.draftId != undefined) {
  is_loading.setValue(true);
  let id = urlparams.draftId;

  //if (localStorage.values.draftID != id) {
    await localStorage.clear();
  //}
  if (urlparams.sageOnly != undefined && urlparams.sageOnly == true) {
    is_sage_only.setValue(true);
  }
  draftID.setValue(id);
  query_draft_details.trigger();
} else {
  let d = localStorage.values.draft;
  console.log(d);
  if (d === undefined || d === null) {
    draftID.setValue(-1);
    //is_loading.setValue(true);
    query_draft_details.trigger();
  } else {
    draftID.setValue(localStorage.values.draftID);
    draft.setValue(d);
  }
}