SELECT
ps.PatientId,
ps.AdmittedDate,
DATEADD(DAY, -14, ps.AdmittedDate) AS ReminderDate,
ps.DischargeDate,
ps.Hospital,
ps.Ward,
DATEDIFF(DAY, ps.AdmittedDate, ps.DischargeDate) + 1 AS LengthOfStay,
DATEADD(MONTH,3,ps.DischargeDate) AS AppointmentDate
FROM
PatientStay ps
WHERE 
--ps.Hospital IN ( 'Oxleas', 'PRUH' )
ps.AdmittedDate BETWEEN '2024-02-01' AND '2024-02-28'
--AND ps.Ward LIKE '%Surgery'
AND ps.Ward LIKE 'D%'
ORDER BY
ps.AdmittedDate DESC,
ps.PatientId DESC;