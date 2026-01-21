# --- Initialize ---
# We create a data frame with columns for the task description and its status
todo_list <- data.frame(
  Task = character(), 
  Status = character(), 
  stringsAsFactors = FALSE
)

# --- Function: Add Tasks ---
add_task <- function(description) {
  new_task <- data.frame(Task = description, Status = "Pending", stringsAsFactors = FALSE)
  # Use <<- to update the global todo_list
  todo_list <<- rbind(todo_list, new_task)
  message(paste("Added:", description))
}

# --- Function: Mark as Completed ---
mark_completed <- function(task_number) {
  if (task_number > 0 && task_number <= nrow(todo_list)) {
    todo_list$Status[task_number] <<- "Completed"
    message(paste("Task", task_number, "marked as complete!"))
  } else {
    stop("Invalid task number. Please check view_tasks().")
  }
}

# --- Function: View All Tasks ---
view_tasks <- function() {
  if (nrow(todo_list) == 0) {
    cat("\nYour to-do list is currently empty.\n")
  } else {
    cat("\n--- Current To-Do List ---\n")
    print(todo_list)
    cat("--------------------------\n")
  }
  
}

# 1. Add some tasks
add_task("Finish R tutorial")
add_task("Buy groceries")
add_task("Call the bank")

# 2. View the list to see the task numbers
view_tasks()

# 3. Mark the first task as completed
mark_completed(1)

# 4. View the updated list
view_tasks()