<html>
<body>
<h3>Employee Attendance</h3>

<form action="mark.jsp" method="post">
    Employee ID: <input type="text" name="id"><br><br>
    Employee Name: <input type="text" name="name"><br><br>
    Status:
    <select name="status">
        <option value="Present">Present</option>
        <option value="Absent">Absent</option>
    </select><br><br>

    <input type="submit" value="Submit Attendance">
</form>

</body>
</html>
