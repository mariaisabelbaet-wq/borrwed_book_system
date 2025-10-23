<?php
include 'db_connection.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Library System</title>

  <style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Segoe UI", Arial, sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  background-color: #dfe6f2;
}

/* Layout */
.container {
  display: flex;
  height: 100vh;
  width: 100%;
  border: 4px solid #00045a;
}

/* Sidebar */
.sidebar {
  width: 25%;
  background-color: #cfd8f1;
  border-right: 4px solid #00045a;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 30px 20px;
}

.logo {
  text-align: center;
  margin-bottom: 15px;
}

.logo img {
  width: 110px;
  margin-bottom: 10px;
}

.logo h2 {
  font-size: 18px;
  color: #001b5c;
  line-height: 1.2;
}

.sidebar h3 {
  font-size: 22px;
  margin: 15px 0;
  font-weight: bold;
}

label {
  display: block;
  text-align: left;
  font-weight: bold;
  margin: 12px 0 5px 10px;
}

input {
  width: 90%;
  padding: 10px;
  border-radius: 8px;
  border: 2px solid #00045a;
  background-color: #f7f8fc;
  font-size: 16px;
  margin: 0 0 10px 10px;
}

.buttons {
  display: flex;
  justify-content: center;
  width: 100%;
  margin-top: auto;
  padding-bottom: 30px;
}

button {
  width: 50%;
  padding: 10px 0;
  font-size: 16px;
  font-weight: bold;
  border-radius: 8px;
  border: 2px solid #00045a;
  background-color: #e3e7f8;
  cursor: pointer;
  transition: 0.2s;
}

button:hover {
  background-color: #bcc5f0;
}

/* Main Content */
.main-content {
  flex: 1;
  padding: 30px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.main-content h2 {
  font-size: 36px;
  font-weight: bold;
  margin-bottom: 20px;
}

.table-container {
  flex: 1;
  overflow-y: auto;
}

table {
  width: 100%;
  border-collapse: collapse;
  border: 3px solid #00045a;
  background-color: #e3ebff;
}

th, td {
  border: 2px solid #00045a;
  padding: 10px;
  text-align: center;
  font-size: 16px;
}

th {
  background-color: #cfd8f1;
  font-weight: bold;
}

.header-controls button {
  background: none;
  border: none;
  font-size: 18px;
  cursor: pointer;
  transition: 0.2s;
}

.header-controls button:hover {
  color: #001b5c;
  transform: scale(1.2);
}

/* Totals */
.totals {
  display: flex;
  justify-content: space-evenly;
  align-items: center;
  margin-top: 20px;
}

.totals div {
  flex: 1;
  margin: 0 10px;
  text-align: center;
  border: 2px solid #00045a;
  background-color: #e3ebff;
  border-radius: 8px;
  padding: 10px 0;
  font-weight: bold;
  font-size: 16px;
}

/* Delete highlight */
.selectable:hover {
  background-color: #ffdddd;
}

.selected-for-delete {
  background-color: #ff9999 !important;
}

/* Save Button Hidden by Default */
#saveBtn {
  display: none;
  margin-top: 20px;
}
  </style>
</head>

<body>
  <div class="container">
    <!-- Left Sidebar -->
    <div class="sidebar">
      <div class="logo">
        <img src="https://upload.wikimedia.org/wikipedia/commons/9/99/Example_logo.svg" alt="Logo">
        <h2>CARBONARA COLLEGE</h2>
      </div>

      <h3>Library System</h3>

      <label>Student I.D</label>
      <input type="text" placeholder="Enter Student ID">

      <label>Full Name</label>
      <input type="text" placeholder="Enter Full Name">

      <label>Borrowed ID</label>
      <input type="text" placeholder="Borrowed ID">

      <label>Borrowed Books</label>
      <input type="text" placeholder="Book Name">

      <div class="buttons">
        <button type="submit">Borrow</button>
      </div>
    </div>

    <!-- Right Side -->
    <div class="main-content">
      <div>
        <h2>History</h2>

        <div class="table-container">
          <table id="studentTable">
            <thead>
              <tr>
                <th>#</th>
                <th>Student ID</th>
                <th>Full Name</th>
                <th>Book ID</th>
                <th>Book Title</th>
                <th>Status</th>
                <th>Date Borrowed</th>
                <th>Date Returned</th>
                <th class="header-controls" style="width:120px">
                  <button onclick="enableEditAll()" id="editAllBtn">✎</button>
                  <button onclick="toggleDeleteMode()" id="deleteModeBtn">🗑</button>
                </th>
              </tr>
            </thead>
            <tbody>
              <?php
              $result = $conn->query("SELECT * FROM borrow_history ORDER BY record_id DESC");
              if ($result->num_rows > 0) {
                $no = 1;
                while ($row = $result->fetch_assoc()) {
                  $statusOptions = "
                    <select class='status-select' onchange='updateStatus(this, {$row['record_id']})'>
                      <option value='Unreturned' " . ($row['return_status'] == 'Unreturned' ? 'selected' : '') . ">Unreturned</option>
                      <option value='Returned' " . ($row['return_status'] == 'Returned' ? 'selected' : '') . ">Returned</option>
                    </select>";

                  echo "<tr>
                          <td>{$no}</td>
                          <td>{$row['student_id']}</td>
                          <td>{$row['fullname']}</td>
                          <td>{$row['book_id']}</td>
                          <td>{$row['book_title']}</td>
                          <td>$statusOptions</td>
                          <td>{$row['date_borrowed']}</td>
                          <td id='returned-{$row['record_id']}'>" . ($row['date_returned'] ?? '-') . "</td>
                        </tr>";
                  $no++;
                }
              } else {
                echo "<tr><td colspan='9'>No records found</td></tr>";
              }
              ?>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Totals at the bottom -->
      <div>
        <div class="totals">
          <?php
          $month = date('m');
          $totalBorrowed = $conn->query("SELECT COUNT(*) AS total FROM borrow_history WHERE MONTH(date_borrowed) = $month")->fetch_assoc()['total'];
          $returned = $conn->query("SELECT COUNT(*) AS total FROM borrow_history WHERE return_status='Returned'")->fetch_assoc()['total'];
          $unreturned = $conn->query("SELECT COUNT(*) AS total FROM borrow_history WHERE return_status='Unreturned'")->fetch_assoc()['total'];
          ?>
          <div>Total borrowed this month: <?= $totalBorrowed ?></div>
          <div>Total returned: <?= $returned ?></div>
          <div>Unreturned books: <?= $unreturned ?></div>
        </div>

        <!-- Hidden Save Button (shows only in edit mode) -->
        <div class="buttons">
          <button id="saveBtn" onclick="saveChanges()">Save</button>
        </div>
      </div>
    </div>
  </div>

  <script>
  let editMode = false;
  let deleteMode = false;

  function enableEditAll() {
    editMode = !editMode;
    document.querySelectorAll('tbody tr').forEach(row => {
      for (let i = 1; i < row.cells.length - 1; i++) {
        row.cells[i].contentEditable = editMode;
        row.cells[i].style.backgroundColor = editMode ? '#fffbe6' : '';
      }
    });

    document.getElementById('editAllBtn').textContent = editMode ? '💾' : '✎';
    document.getElementById('saveBtn').style.display = editMode ? 'block' : 'none';
  }

  function toggleDeleteMode() {
    deleteMode = !deleteMode;
    document.querySelectorAll('tbody tr').forEach(row => {
      row.classList.toggle('selectable', deleteMode);
      row.classList.remove('selected-for-delete');
    });
  }

  document.addEventListener('click', e => {
    const tr = e.target.closest('tbody tr');
    if (!tr || !deleteMode) return;
    tr.classList.toggle('selected-for-delete');
  });

  function updateStatus(select, recordId) {
    const status = select.value;
    const dateReturnedCell = document.getElementById("returned-" + recordId);
    let dateReturned = "-";

    if (status === "Returned") {
      const today = new Date().toISOString().split('T')[0];
      dateReturned = today;
      dateReturnedCell.textContent = today;
    } else {
      dateReturnedCell.textContent = "-";
    }

    fetch("update_status.php", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: `record_id=${recordId}&status=${status}&date_returned=${dateReturned}`
    });
  }

  function saveChanges() {
    alert("All changes saved successfully!");
    document.getElementById("saveBtn").style.display = "none";
    document.getElementById('editAllBtn').textContent = '✎';
    editMode = false;
  }
  </script>
</body>
</html>
