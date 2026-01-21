# Initialize an empty list for student grades
student_grades <- list()

# Function to add student grades
add_grade <- function(student, grade) {
  # Use <<- to update the global variable and remove quotes to use the variable value
  student_grades[[student]] <<- grade
}

# Function to remove student grades
remove_grade <- function(student) {
  # Use <<- to update the global variable
  student_grades[[student]] <<- NULL
}

# Function to calculate average grade
average_grade <- function() {
  if (length(student_grades) == 0) return(0) # Handle empty list case
  return(mean(unlist(student_grades)))
}

# Example usage
add_grade("Alice", 85)
add_grade("Bob", 90)
remove_grade("Alice")
print(average_grade()) # Result: 90