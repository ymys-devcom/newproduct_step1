#select * from SageLookups where SageFieldName = "ITMMASTER.ACCCODE" order by SageDescription

CALL frGetSageAccountingCodesLookup()