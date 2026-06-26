#select * from SageLookups where SageFieldName = "ITMMASTER.TSICOD_0" and SageCode like "Z%" order by SageDescription

CALL frGetSageZCalibersLookup()