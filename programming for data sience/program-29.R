# --- Initialize ---
customer_data <- list(
  Alice = c(200, 150, 300),
  Bob = c(100, 80, 150),
  Charlie = c(250, 300, 100)
)

# --- Function: Add Customer or Purchase ---
add_purchase <- function(name, amount) {
  if (name %in% names(customer_data)) {
    customer_data[[name]] <<- c(customer_data[[name]], amount)
  } else {
    customer_data[[name]] <<- amount
  }
}

# --- Function: Remove Customer ---
remove_customer <- function(name) {
  customer_data[[name]] <<- NULL
}

# --- Function: Analyze Purchases ---
analyze_customers <- function() {
  # Calculate totals using sapply
  totals <- sapply(customer_data, sum)
  
  cat("--- Total Purchases ---\n")
  print(totals)
  
  # Find Min/Max
  highest <- names(totals)[which.max(totals)]
  lowest <- names(totals)[which.min(totals)]
  
  cat("\nInsights:\n")
  cat("Highest Spender:", highest, "(", max(totals), ")\n")
  cat("Lowest Spender:", lowest, "(", min(totals), ")\n")
}

# --- Example Usage ---
add_purchase("Alice", 50)
add_purchase("David", 500)
remove_customer("Bob")
analyze_customers()