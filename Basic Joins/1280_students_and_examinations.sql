/*
===============================================================================
Problem: 1280. Students and Examinations
Difficulty: Easy | Topic: CROSS JOIN, LEFT JOIN, GROUP BY
Link: https://leetcode.com/problems/students-and-examinations/
===============================================================================

1. Business Goal / المطلوب باختصار:
   - عايزنى احسب عدد مرات حضور كل طالب فى كل مادة واحط 0 لو الطالب دا محضرش فى المادة 

2. Approach & Logic / فكرة الحل:
   - Cross Join طالما قالى كل طالب فى كل مادى يبقى هستخدم 
   - بتاع الطالب والمواد اللى حضرها id لانه هو اللى فيه ال Examinations مع left outer join وعشان احسب عدد مرات الحضور فهعمل 
   - count(*)بدلا من count(ex.Examinations) عشان الصفوف غير المتطابقة تتعد بـ 0 هستخدم 

3. Edge Cases & Traps / التركّات والـ NULLs:
   
===============================================================================
*/

SELECT
    std.student_id,
    std.student_name,
    sub.subject_name,
    COUNT(ex.subject_name) AS attended_exams
FROM Students AS std
CROSS JOIN Subjects AS sub
LEFT OUTER JOIN Examinations AS ex
    ON std.student_id = ex.student_id
   AND sub.subject_name = ex.subject_name
GROUP BY
    std.student_id,
    std.student_name,
    sub.subject_name
