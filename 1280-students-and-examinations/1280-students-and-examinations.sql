SELECT
    st.student_id,
    st.student_name,
    su.subject_name,
    COALESCE(attended_exams,0) AS attended_exams
FROM students st
CROSS JOIN subjects su
LEFT JOIN (
SELECT
    student_id,
    subject_name,
    COUNT(*) AS attended_exams
FROM examinations
GROUP BY student_id, subject_name
) AS ex
ON st.student_id = ex.student_id
AND su.subject_name = ex.subject_name
ORDER BY student_id, subject_name