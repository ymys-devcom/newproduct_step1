<Container
  id="steppedContainer"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  marginType="normal"
  padding="12px"
  showBody={true}
  showFooter={true}
  showHeader={true}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <Steps
      id="steps2"
      events={[]}
      hidden="true"
      horizontalAlign="center"
      indicateCompletedSteps={true}
      itemMode="static"
      marginType="normal"
      showStepNumbers={true}
      style={{ ordered: [{ inactiveBackground: "rgba(184, 180, 180, 0.6)" }] }}
      targetContainerId="steppedContainer"
      value="General"
    >
      <Option id="66604" label="General Info (X3)" value="General" />
      <Option id="1b687" label="Shipping (X3)" value="Shipping" />
      <Option id="de2bd" label="Sites (X3)" value="Sites" />
      <Option
        id="7cec4"
        hidden={'{{distribution_zone.value == "I"}}'}
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="9fa18"
        hidden={false}
        label="Review and Submit"
        value="Submit"
      />
    </Steps>
    <Tabs
      id="steps"
      alignment="center"
      disabled="{{is_loading.value}}"
      itemMode="static"
      style={{ ordered: [{ pillBorderRadius: "16px" }] }}
      value="{{ self.values[0] }}"
    >
      <Option
        id="4220f"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep1 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep1 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="General Info (X3)"
        value="General"
      />
      <Option
        id="b62d7"
        disabled={
          '{{draft.value.State == "Draft" && localStorage.values.isValidStep2 == \nundefined }}'
        }
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep2 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep2 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Shipping (X3)"
        value="Shipping"
      />
      <Option
        id="f15f8"
        disabled={
          '{{ draft.value.State == "Draft" && localStorage.values.isValidStep3 == \nundefined }}'
        }
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep3 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep3 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Sites (X3)"
        value="Sites"
      />
      <Option
        id="b215c"
        disabled={
          '{{draft.value.State == "Draft" && localStorage.values.isValidStep4 == \nundefined }}'
        }
        hidden={
          '{{distribution_zone.value == "I" || is_sage_only.value == true }}'
        }
        icon={
          '{{ localStorage.values.isValidStep4 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep4== true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="6b4e8"
        disabled={
          '{{draft.value.State == "Draft" && localStorage.values.isValidStep4 == undefined }}'
        }
        icon="bold/interface-geometric-circle-alternate"
        iconPosition="left"
        label="Review and Submit"
        value="Submit"
      />
      <Event
        id="1d25cc37"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'var appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c";\n\nswitch (steps.selectedIndex) {\n  case 0: \n    appID = "6abdc46c-1cdf-11ef-acc3-d7a0eda619af"; \n    break;\n  case 1: \n    appID = "7193db28-1cdf-11ef-84dd-039d8b6046e1"; \n    break;\n  case 2: \n    appID = "80bc7902-1cdf-11ef-84dd-8731e4e2d072"; \n    break;\n  case 3: \n    appID = "853d5618-1cdf-11ef-84dd-bf18abdfbc52"; \n    break;\n  default: \n    appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c"; \n    break;\n}\n\nconst formValidated = await form_general.validate();\nawait update_draft_from_ui.trigger();\n\nif (!formValidated) {\n  modalFormValidation.show();\n  is_loading.setValue(false);\n  localStorage.setValue("isValidStep1", false);\n} else {\n  await localStorage.setValue("isValidStep1", true);\n  utils.openApp(appID, {queryParams: {_embed: "true"}});\n}\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Tabs>
  </Header>
  <View
    id="20d98"
    label="General Info (X3)"
    tooltip="Product Details for SAGE X3"
    viewKey="Step_1"
  >
    <Form
      id="form_general"
      disabled={'{{ current_state.value != "Draft" }}'}
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      initialData=""
      loading="{{is_loading.value}}"
      marginType="normal"
      overflowType="hidden"
      padding="12px"
      requireValidation={true}
      resetAfterSubmit={true}
      showBody={true}
      showHeader={true}
      style={{
        ordered: [{ borderRadius: "8px" }, { border: "surfacePrimary" }],
      }}
    >
      <Header>
        <Text
          id="formTitle1"
          marginType="normal"
          value="#### General (X3)"
          verticalAlign="center"
        />
      </Header>
      <Body>
        <SegmentedControl
          id="distribution_zone"
          itemMode="static"
          label="Distribution Zone"
          marginType="normal"
          paddingType="spacious"
          style={{
            ordered: [
              { background: "surfacePrimary" },
              { border: "rgb(127, 37, 37)" },
              { indicatorBackground: "rgb(127, 37, 37)" },
              { labels: "rgb(0, 0, 0)" },
            ],
          }}
          value="{{ draft.value.DistributionZone != undefined ? draft.value.DistributionZone : self.values[0] }}"
        >
          <Option id="cc210" label="Public Website" value="P" />
          <Option id="25a73" label="Internal Use (Parts, etc.)" value="I" />
          <Event
            id="21a959b2"
            enabled={'{{self.value == "I"}}'}
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "null" }] }}
            pluginId="upc_barcode"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </SegmentedControl>
        <Select
          id="item_type"
          captionByIndex=""
          colorByIndex=""
          data="{{ query_item_types.data }}"
          deprecatedLabels={[]}
          disabled=""
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hidden=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          label="Item Type"
          labels="{{ item.SageDescription }}"
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ draft.value.ItemType != null ? draft.value.ItemType : "MAN" }}'
          }
          values="{{ item.SageCode }}"
        >
          <Event
            id="1db494ce"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: 'if (item_type.value != "PBOM") {\n  assembly_time.clearValue();\n}\n',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="a3568b8d"
            enabled="{{product_code.value.trim().length > 0}}"
            event="change"
            method="validate"
            params={{ ordered: [] }}
            pluginId="product_code"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <NumberInput
          id="assembly_time"
          allowNull={true}
          decimalPlaces="0"
          disabled={'{{item_type.value != "PBOM"}}'}
          hidden="true"
          inputValue={0}
          label="Assembly Time (mins)"
          labelWidth="67"
          marginType="normal"
          min="0"
          placeholder="Enter value"
          required={'{{item_type.value == "PBOM"}}'}
          showClear={true}
          showSeparators={true}
          value="{{ draft.value.AssemblyTime }}"
        />
        <SegmentedControl
          id="fba_product"
          data=""
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex=""
          formDataKey=""
          iconByIndex=""
          iconPositionByIndex=""
          itemMode="static"
          label="FBA Product"
          labels=""
          labelWidth="67
"
          marginType="normal"
          paddingType="spacious"
          required={true}
          style={{
            ordered: [
              { background: "surfacePrimary" },
              { border: "rgb(127, 37, 37)" },
              { indicatorBackground: "rgb(127, 37, 37)" },
              { labels: "rgb(0, 0, 0)" },
            ],
          }}
          value="{{ draft.value.FBAProduct != undefined && draft.value.FBAProduct != null ? draft.value.FBAProduct : 0}}"
          values=""
        >
          <Option
            id="0c798"
            disabled={false}
            iconPosition="left"
            label="Yes"
            value="1"
          />
          <Option
            id="28aa9"
            disabled={false}
            iconPosition="left"
            label="No"
            value="0"
          />
        </SegmentedControl>
        <SegmentedControl
          id="amazon_only"
          data=""
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex=""
          formDataKey=""
          iconByIndex=""
          iconPositionByIndex=""
          itemMode="static"
          label="Amazon Only Product"
          labels=""
          labelWidth="67
"
          marginType="normal"
          paddingType="spacious"
          required={true}
          style={{
            ordered: [
              { background: "surfacePrimary" },
              { border: "rgb(127, 37, 37)" },
              { indicatorBackground: "rgb(127, 37, 37)" },
              { labels: "rgb(0, 0, 0)" },
            ],
          }}
          value="{{ draft.value.AmazonOnly != undefined && draft.value.AmazonOnly != null ? draft.value.AmazonOnly : 0}}"
          values=""
        >
          <Option
            id="0c798"
            disabled={false}
            iconPosition="left"
            label="Yes"
            value="1"
          />
          <Option
            id="28aa9"
            disabled={false}
            iconPosition="left"
            label="No"
            value="0"
          />
          <Event
            id="52cc0f38"
            event="change"
            method="validate"
            params={{ ordered: [] }}
            pluginId="product_code"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </SegmentedControl>
        <TextInput
          id="product_code"
          customValidation={
            '{{ self.value != null && self.value.trim().length > 0 && !(/^[a-zA-Z0-9\\/-]+$/.test(self.value)) ? "Only alphanumeric characters, - and / symbols are allowed." : \n  (account_code.value == "CONSV" && product_code.value.length > 0 && product_code.value[product_code.value.length - 1].toUpperCase() != "C" ? "Product code should end with \'C\' for Consignment Product" : \n  (amazon_only.value == 1 && product_code.value.length > 0 && !(product_code.value.toUpperCase().endsWith("-AZ")) ? "Product code should end with \'-AZ\' for Amazon Only Product" : \n  (item_type.value == "CBOM" && product_code.value.length > 0 && !(product_code.value.toUpperCase().includes("-KT") || product_code.value.toUpperCase().includes("-KIT")) ? "Product code should end with \'-KT\' for kits" : \n  (category.selectedItem != null && category.selectedItem.ExternalCategoryID == 5050 && product_code.value.length > 0 && product_code.value.toUpperCase().substring(product_code.value.indexOf("-"), product_code.value.indexOf("-") - 1) != "P" ? "Product code should have \'P\' before the 1st dash for Parts product" : "")))) }}'
          }
          label="Product Code"
          marginType="normal"
          maxLength="20"
          placeholder="Product Code"
          required={true}
          value={
            '{{ draft.value.ProductCode != undefined ? draft.value.ProductCode : ""}}'
          }
        >
          <Event
            id="372007dc"
            event="blur"
            method="trigger"
            params={{
              ordered: [
                {
                  options: {
                    object: {
                      onSuccess: null,
                      onFailure: null,
                      additionalScope: null,
                    },
                  },
                },
              ],
            }}
            pluginId="update_sites_product"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </TextInput>
        <TextInput
          id="mfr_part_number"
          formDataKey="manufacturer_part"
          label="Mfr. Part Number"
          marginType="normal"
          maxLength="30"
          placeholder="Enter value"
          required={true}
          value="{{ draft.value.MPN }}"
        />
        <TextInput
          id="upc_barcode"
          customValidation={
            '{{ self.value != null && self.value.trim() != "" && (/*isNaN(Number(self.value))*/ !(/^\\d+$/.test(self.value)) || self.value.toString().length > 13) ? "UPC code must be 13 digits or less" : "" }}'
          }
          disabled={'{{ distribution_zone.value == "I" }}'}
          formDataKey="barcode_x3"
          label="UPC / Barcode X3"
          marginType="normal"
          placeholder={
            '{{ distribution_zone.value == "I" ? "Will be assigned by Sage on save" : "Enter value" }}'
          }
          showClear={true}
          value="{{ draft.value.BarcodeX3 }}"
        >
          <Event
            id="fb98da63"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (upc_barcode.value != null && upc_barcode.value.trim().length > 0) {\n  await upc_code.setValue(upc_barcode.value.trim());\n  is_validating.setValue(true);\n  query_duplicates_check.trigger();\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </TextInput>
        <TextInput
          id="description1"
          label="Name"
          marginType="normal"
          maxLength="50"
          placeholder="Product Name (SAGE Description)"
          required={'{{distribution_zone.value == "P"}}'}
          value="{{ draft.value.Description }}"
        />
        <TextInput
          id="description2"
          label="Name continued"
          marginType="normal"
          maxLength="50"
          placeholder="[optional]"
          value="{{ draft.value.Description2 }}"
        />
        <Select
          id="category"
          allowCustomValue={true}
          captionByIndex=""
          colorByIndex=""
          data="{{ query_categories.data }}"
          disabled="false"
          disabledByIndex=""
          emptyMessage="No options"
          fallbackTextByIndex=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          label="Category"
          labels="{{ item.ExternalCategoryID }} - {{ item.ExternalCategoryName }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select a category"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value="{{ parseInt(draft.value.Category)}}"
          values="{{ item.CategoryID }}"
        >
          <Option id="b5197" disabled={false} hidden={false} value="Option 1" />
          <Event
            id="8eda1dbd"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: 'console.log("blur");\ncategory.setHidden(true);\ncategory.setHidden(false);',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <Select
          id="brand"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_brands.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Brand"
          labels="{{ item.ShortBrandName }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select a brand"
          required={'{{distribution_zone.value == "P"}}'}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value="{{ draft.value.Brand }}"
          values="{{ item.ManufacturerID }}"
        />
        <Select
          id="supplier_no"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_suppliers.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Supplier Number"
          labels="{{ item.SageCode }} - {{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value="{{ draft.value.SupplierNumber }}"
          values="{{ item.SageCode }}"
        />
        <Select
          id="caliber"
          captionByIndex={[]}
          colorByIndex={[]}
          data="{{ query_calibers.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          hiddenByIndex={
            '{{ category.selectedIndex == null || !([1000, 1010, 2000, 2010, 3000, 3010, 3020].includes(category.selectedItem.ExternalCategoryID)) || ([1000, 1010, 2000, 2010, 3000, 3010].includes(category.selectedItem.ExternalCategoryID) && item.FeatureName != "Caliber")  || (category.selectedItem.ExternalCategoryID == 3020 && item.FeatureName != "FirearmCaliber") }}'
          }
          iconByIndex={[]}
          imageByIndex={[]}
          label="Caliber"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select a caliber"
          required="{{category.selectedIndex != null && ([1000, 1010, 2000, 2010, 3000, 3010, 3020].includes(category.selectedItem.ExternalCategoryID)) }}"
          searchMode="caseInsensitive"
          showClear={true}
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value="{{ draft.value.Caliber != undefined && draft.value.Caliber.length > 0 ? draft.value.Caliber : null }}"
          values="{{ item.SageCode }}"
        />
        <Select
          id="item_model"
          allowDeselect={true}
          captionByIndex="{{ item.SageCode }}"
          colorByIndex={[]}
          data="{{ query_models.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Item Model"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Enter a Model or choose existing"
          searchMode="caseInsensitive"
          showClear={true}
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value="{{ draft.value.ItemModel }}"
          values="{{ item.SageCode }}"
        />
        <Select
          id="supplier_pack_qty_uom"
          captionByIndex=""
          colorByIndex=""
          data=""
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          itemMode="static"
          label=""
          labels=""
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value="EA"
          values=""
        >
          <Option id="b2520" disabled={false} hidden={false} value="EA" />
        </Select>
        <NumberInput
          id="supplier_pack_qty"
          allowNull={true}
          decimalPlaces="2"
          inputValue={0}
          label="Supplier Case Pack Quantity"
          labelWidth="67"
          marginType="normal"
          placeholder="Enter value"
          required={true}
          showSeparators={true}
          value="{{ draft.value.SupplierCasePackQuantity }}"
        />
        <NumberInput
          id="list_price"
          allowNull={true}
          currency="{{ list_price_currency.value }}"
          decimalPlaces="2"
          format="currency"
          hidden=""
          inputValue={0}
          label="Estimated Cost"
          labelWidth="67
"
          marginType="normal"
          placeholder="Enter value"
          required={true}
          showSeparators={true}
          value="{{ draft.value.PriceList }}"
        />
        <Select
          id="list_price_currency"
          captionByIndex=""
          colorByIndex=""
          data=""
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey="currency"
          hidden=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          itemMode="static"
          label=""
          labels=""
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select a currency"
          required={true}
          searchMode="disabled"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ draft.value.Currency != undefined && draft.value.Currency.length > 0 ? draft.value.Currency : "USD" }}'
          }
          values=""
        >
          <Option id="2e766" disabled={false} hidden={false} value="CAD" />
          <Option id="8e586" disabled={false} hidden={false} value="EUR" />
          <Option id="ab34d" disabled={false} hidden={false} value="USD" />
        </Select>
        <Text
          id="text11"
          heightType="fixed"
          marginType="normal"
          value="This is estimated landed cost of the product in the US$"
          verticalAlign="center"
        />
        <Select
          id="condition"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_conditions.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Condition"
          labels="{{ item.SageDescription }}"
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value={
            '{{ draft.value != null  && draft.value.Condition != undefined && draft.value.Condition != null ? draft.value.Condition : "NEW" }}'
          }
          values="{{ item.SageCode }}"
        />
        <Select
          id="account_code"
          captionByIndex=""
          colorByIndex=""
          data="{{ query_account_codes.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          label="Accounting Code"
          labels="{{ item.SageDescription }}"
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ draft.value.AccountingCode != undefined && draft.value.AccountingCode.length > 0 ? draft.value.AccountingCode: "FINPRODUCT" }}'
          }
          values="{{ item.SageCode }}"
        >
          <Event
            id="3ad96b8e"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: 'product_code.validate();\n/*\nif (this.value == "FINPROD") {\n  landed_cost_coef.value = 1\n  suggestion_type.value = 1\n}\nlanded_cost_coef.disabled = this.value == "FINPROD"\nsuggestion_type.disabled = this.value == "FINPROD"\n*/',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <Select
          id="status"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_product_statuses.data }}"
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Product Status"
          labels="{{ item.SageDescription }}"
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value={
            '{{draft.value.ProductStatus != undefined && draft.value.ProductStatus != null ? draft.value.ProductStatus : "1" }}\n'
          }
          values="{{ item.SageCode }}"
        />
      </Body>
      <Footer>
        <Button
          id="formButton1"
          marginType="normal"
          submit={true}
          submitTargetId="form_general"
          text="Submit"
        />
      </Footer>
    </Form>
  </View>
  <Footer>
    <Button
      id="button2"
      disabled="{{ is_loading.value || draftID.value <= 0 }}"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Duplicate Product"
    >
      <Event
        id="4cc65f1c"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="duplicate_draft"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="nextButton"
      disabled="{{ is_validating.value  || query_item_types.isFetching || query_categories.isFetching || query_brands.isFetching || query_calibers.isFetching || query_zcalibers.isFetching || query_models.isFetching || query_suppliers.isFetching || query_conditions.isFetching || query_account_codes.isFetching || query_product_statuses.isFetching }}"
      iconAfter="bold/interface-arrows-right-alternate"
      marginType="normal"
      submitTargetId=""
      text="Next"
    >
      <Event
        id="18454dec"
        enabled=""
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'const formValidated = await form_general.validate();\nawait update_draft_from_ui.trigger();\n//steppedContainer.showNextVisibleView();\n//if (steppedContainer.currentViewIndex == 0) {\n  //await form_general.validate();\n  //form_shipping.validate();\n  //form_site.validate();\n  if (!formValidated) { //|| form_shipping.invalid || form_site.invalid\n    modalFormValidation.show();\n    is_loading.setValue(false);\n    localStorage.setValue("isValidStep1", false);\n  } else {\n    await localStorage.setValue("isValidStep1", true);\n    utils.openApp("7193db28-1cdf-11ef-84dd-039d8b6046e1", {queryParams: {_embed: "true"}});\n  }\n//} else {\n//  steppedContainer.showNextVisibleView();  \n//}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs=""
        waitType="debounce"
      />
      <Event
        id="67b8591d"
        event="click"
        method="setValue"
        params={{ ordered: [{ value: "true" }] }}
        pluginId="is_loading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</Container>
