<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="csrf-token" content="{{ csrf_token() }}">
<title>Multiple Task Module</title>
<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
<style>
  body {
    font-family: Arial, sans-serif;
    max-width: 480px;
    margin: 30px auto;
    padding: 10px;
  }
  h2 {
    text-align: center;
    margin-bottom: 20px;
  }
  #tasks-container > div {
    margin-bottom: 12px;
    display: flex;
    gap: 8px;
  }
  input.title, input.description {
    padding: 6px 8px;
    font-size: 14px;
    border: 1px solid #ccc;
    border-radius: 4px;
  }
  input.title {
    flex: 1.5;
  }
  input.description {
    flex: 2;
  }
  button.remove-btn {
    background-color: #d9534f;
    border: none;
    color: white;
    border-radius: 4px;
    padding: 6px 12px;
    cursor: pointer;
  }
  button.remove-btn:hover {
    background-color: #c9302c;
  }
  #add-task, #submit-tasks {
    padding: 8px 16px;
    margin-right: 10px;
    cursor: pointer;
    border-radius: 4px;
    border: none;
    font-size: 15px;
  }
  #add-task {
    background-color: #0275d8;
    color: white;
  }
  #add-task:hover {
    background-color: #025aa5;
  }
  #submit-tasks {
    background-color: #5cb85c;
    color: white;
  }
  #submit-tasks:hover {
    background-color: #449d44;
  }
  #message {
    margin-top: 20px;
    font-weight: bold;
    text-align: center;
    display: none;
  }
  #message.success {
    color: green;
  }
  #message.error {
    color: red;
  }
</style>
</head>
<body>

<h2>Multiple Task Module</h2>

<div id="tasks-container"></div>

<button id="add-task" onclick="addTask()">Add New Task</button>
<button id="submit-tasks" onclick="submitTasks()">Submit Tasks</button>

<div id="message"></div>

<script>
  window.onload = () => addTask();

  function addTask() {
    const container = document.getElementById('tasks-container');
    const div = document.createElement('div');

    div.innerHTML = `
      <input type="text" class="title" name="title" placeholder="Task Title" required />
      <input type="text" class="description" name="description" placeholder="Description (optional)" />
      <button type="button" class="remove-btn" onclick="removeTask(this)">Remove</button>
    `;
    container.appendChild(div);
  }

  function removeTask(button) {
    const container = document.getElementById('tasks-container');
    if (container.children.length > 1) {
      button.parentElement.remove();
    } else {
      alert('At least one task is required.');
    }
  }

  async function submitTasks() {
    const container = document.getElementById('tasks-container');
    const taskRows = container.querySelectorAll('div');

    let tasks = [];

    for (let row of taskRows) {
      const title = row.querySelector('input.title').value.trim();
      const description = row.querySelector('input.description').value.trim();

      if (!title) {
        showMessage('Please fill all task titles!', 'error');
        return;
      }

      tasks.push({ title, description });
    }

    try {
      const csrfToken = document.querySelector('meta[name="csrf-token"]').getAttribute('content');

      const response = await axios.post('/api/tasks', { tasks }, {
        headers: {
          'X-CSRF-TOKEN': csrfToken,
          'Content-Type': 'application/json',
          'Accept': 'application/json'
        }
      });

      showMessage(response.data.message || 'Tasks submitted successfully!', 'success');
      container.innerHTML = '';
      addTask();

    } catch (error) {
      if (error.response && error.response.data.errors) {
        let errors = error.response.data.errors;
        let msg = '';
        for (let key in errors) {
          msg += errors[key].join(', ') + '\n';
        }
        showMessage(msg.trim(), 'error');
      } else {
        showMessage('Something went wrong!', 'error');
      }
    }
  }

  function showMessage(msg, type) {
    const messageDiv = document.getElementById('message');
    messageDiv.textContent = msg;
    messageDiv.className = type;
    messageDiv.style.display = 'block';

    setTimeout(() => {
      messageDiv.style.display = 'none';
    }, 4000);
  }
</script>

</body>
</html>
