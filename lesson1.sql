SELECT 
     ps.PatientId
    ,ps.Hospital
    ,ps.Ward
    ,ps.AdmittedDate 
    ,ps.DischargeDate
    ,DATEADD(WEEK, -2, ps.AdmittedDate) AS ReminderDate
    ,DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) + 1 AS DaysInHospital
from patientstay ps
WHERE Hospital IN ('kingston', 'PRUH')
ORDER BY
    ps.PatientId DESC

SELECT * FROM PatientStay
SELECT * from DimHospital

SELECT
    p.PatientId
    ,p.AdmittedDate
    ,p.DischargeDate
    ,h.HospitalType
    ,p.Hospital
    
FROM PatientStay p LEFT JOIN DimHospitalBad h on p.Hospital = h.Hospital
WHERE h.Hospital IS NULL



