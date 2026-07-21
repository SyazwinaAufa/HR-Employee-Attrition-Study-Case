select*from employee

---1. Hitung total jumlah karyawan.
select count(employeecount) from employee

---2. Hitung total karyawan yang keluar (Attrition = Yes).
select count(attrition) from employee where attrition='yes'

---3. Hitung persentase attrition dari total karyawan.
select (sum(case when attrition='yes' then 1 else 0 end)*100)/count(attrition) from employee

---4. Hitung rata-rata umur karyawan.
select avg(age) from employee

---5. Hitung rata-rata MonthlyIncome karyawan.
select avg(MonthlyIncome) from employee

---6. Tampilkan jumlah karyawan per departemen.
select department, count(employeecount) from employee group by department

---7. Hitung rata-rata lama kerja (YearsAtCompany) per departemen.
select department, avg(YearsAtCompany) from employee group by department

---8. Hitung jumlah karyawan per gender.
select gender, count(employeecount) from employee group by gender

---9. Hitung jumlah karyawan per EducationField.
select EducationField, count(employeecount) from employee group by EducationField

---10. Cari karyawan dengan MonthlyIncome tertinggi.
select max(MonthlyIncome) from employee

---11. Hitung attrition rate per departemen.
select department, (sum(case when attrition='yes' then 1 else 0 end)*100)/count(attrition) as prctg from employee group by department

---12. Tampilkan top 3 job role dengan gaji rata-rata tertinggi.
select top 3 jobrole, avg(monthlyincome) as avgincome from employee group by jobrole order by avgincome desc

---13. Hitung rata-rata YearsAtCompany untuk karyawan yang resign vs tidak resign.
select attrition, avg(YearsAtCompany) from employee group by attrition

---14. Hitung rata-rata JobSatisfaction per departemen.
select department, avg(JobSatisfaction) from employee group by department

---15. Hitung persentase karyawan yang resign berdasarkan gender.
select gender, (sum(case when attrition='yes' then 1 else 0 end)*100)/count(attrition) as prctg from employee group by gender

select*from employee

---16. Cari karyawan dengan masa kerja > 10 tahun yang tetap bertahan.
select* from employee where totalworkingyears>10 and attrition='no'

---17. Cari rata-rata gaji berdasarkan level pendidikan (Education).
select Education, avg(monthlyincome) from employee group by Education

---18. Cari persentase attrition untuk karyawan dengan OverTime = Yes.
select (sum(case when attrition='yes' then 1 else 0 end)*100)/count(attrition) as prctg from employee where overtime='yes'

---19. Hitung rata-rata gaji per job role yang mengalami attrition.
select jobrole, avg(monthlyincome) from employee where attrition='yes' group by jobrole

---20. Hitung rata-rata umur karyawan yang resign per job role.
select jobrole, avg(age) from employee where attrition='yes' group by jobrole

---21. Buat ranking job role berdasarkan tingkat attrition tertinggi.
select jobrole, rank() over(order by count(attrition) desc) from employee where attrition='yes' group by jobrole

---22. Cari departemen dengan gap gaji terbesar antara karyawan bertahan vs resign.
select top 1 department, (abs(avg(case when attrition='yes' then MonthlyIncome else null end)- avg(case when attrition='no' then MonthlyIncome else null end))) as gapIncome from employee group by department
order by gapIncome desc

---23. Cari top 3 faktor yang paling berhubungan dengan attrition (contoh: OverTime, JobSatisfaction, DistanceFromHome).
select attrition, avg(age) as age, avg(dailyrate) as dailyrate, avg(distancefromhome) as distfromhome, avg(education) as edu, avg(environmentsatisfaction) as envsatisf, avg(hourlyrate) as hourlyrate,
avg(jobinvolvement) as jobinvl, avg(monthlyincome) as monthlyincome, count(case when overtime='yes' then 1 else 0 end) as overtime, avg(percentsalaryhike) as percsalaryhike,
avg(performancerating) as perfrating, avg(YearsAtCompany) as yearcompany, avg(cast(yearssincelastpromotion as int)) as sincelastpromot, avg(relationshipsatisfaction) as relsast, 
avg(worklifebalance) as wlb from employee group by attrition order by attrition asc

--- answer: age, dailyrate, monthlyincome

select*from employee

---24. Hitung attrition rate per range umur (misal 20-30, 31-40, dst).

with agerange as (select case when age between 18 and 25 then '18-25' when age between 26 and 30 then '26-30' when age between 31 and 40 then '31-40' when age between 41 and 55 then '41-55' 
else '55+' end as rentangusia, attrition from employee) select rentangusia, count(case when attrition='yes' then 1 else null end) as att from agerange group by rentangusia order by rentangusia

---25. Hitung rata-rata gaji per range lama kerja (0-2, 3-5, >5 tahun).
with longwork as(select case when TotalWorkingYears between 0 and 5 then '0-5' when TotalWorkingYears between 6 and 10 then '6-10' when TotalWorkingYears between 11 and 20 then '11-20' else '21+' 
end as totalworking, monthlyincome from employee) select totalworking, avg(monthlyincome) as avgincome from longwork group by totalworking order by  avg(monthlyincome) desc

---26. Buat cohort attrition berdasarkan tahun bekerja (YearsAtCompany).
with tahunbekerja as(select case when YearsAtCompany between 0 and 5 then '0-5' when YearsAtCompany between 6 and 10 then '6-10' when YearsAtCompany between 11 and 20 then '11-20' else '21+' 
end as years, attrition from employee) select years, count(case when attrition='yes' then 1 else null end) as yes, count(case when attrition='no' then 1 else null end) as no from tahunbekerja 
group by years

---27. Hitung jumlah promosi rata-rata (YearsSinceLastPromotion) antara karyawan yang resign vs tidak. 127 yes
select attrition, count(case when YearsSinceLastPromotion <>0 then 1 else null end) as jumlahpromosi from employee group by attrition 

---28. Cari job role dengan attrition rate tertinggi untuk karyawan bergaji rendah (< 3000).
-- laboratory
with job as (select jobrole, case when attrition='yes' then 1 else 0 end as attrate from employee where MonthlyIncome<3000) select top 1 jobrole, (sum(attrate)*100)/count(attrate) as pctg from job 
group by jobrole order by pctg desc

---29. Hitung persentase attrition karyawan dengan jarak rumah > 10 km.
select (sum(case when attrition='yes' then 1 else 0 end)*100)/count(attrition) as pctg from employee where DistanceFromHome>10 

---30. Analisis siapa yang paling berisiko resign (kombinasi job role, overtime, age).
select top 3 jobrole, overtime, avg(age) as avgAge from employee where attrition='no' and overtime='yes' group by jobrole, overtime order by avgAge desc
