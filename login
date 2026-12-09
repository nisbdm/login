
<!DOCTYPE html>
<html>
<head>
    <title>GHPS KARLAKOPPA</title>
</head>
<body>

<h2>Student Admission Form</h2>

<form id="studentForm">

    <label>Student Name:</label>
    <input type="text" id="name" required>
    <br><br>

    <label>Father Name:</label>
    <input type="text" id="father" required>
    <br><br>

    <label>Class:</label>
    <select id="class">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
        <option>5</option>
        <option>6</option>
        <option>7</option>
    </select>
    <br><br>

    <button type="submit">Save Data</button>

</form>

<h3>Saved Student Records</h3>
<div id="records"></div>

<script>

let students = JSON.parse(
    localStorage.getItem("students") || "[]"
);

function displayData() {
    document.getElementById("records").innerHTML =
        students.map((s, i) =>
        `<p>${i+1}. ${s.name} - ${s.father} - Class ${s.class}</p>`
        ).join("");
}

document.getElementById("studentForm")
.addEventListener("submit", function(e) {

    e.preventDefault();

    let student = {
        name: document.getElementById("name").value,
        father: document.getElementById("father").value,
        class: document.getElementById("class").value
    };

    students.push(student);

    localStorage.setItem(
        "students",
        JSON.stringify(students)
    );

    this.reset();
    displayData();

    alert("Student Data Saved Successfully!");

});

displayData();

</script>

</body>
</html>

