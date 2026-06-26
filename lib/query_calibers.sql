/*
select s.*, f.FeatureName from SageLookups as s 
inner join Features as f on f.FeatureID = s.FeatureID 
where SageFieldName = "ITMMASTER.TSICOD_0" -- and SageCode not like "Z%" order by SageDescription
*/
CALL frGetSageCalibersLookup()