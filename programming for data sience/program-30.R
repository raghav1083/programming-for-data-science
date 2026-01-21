# --- Initialize ---
library_system <- list(
  "The Hobbit" = c("Alice", "Bob"),
  "1984" = c("Charlie", "Alice"),
  "Moby Dick" = c("Bob")
)

# --- Function: Add Book or Borrower ---
add_borrower <- function(book_title, borrower_name) {
  if (book_title %in% names(library_system)) {
    # Append borrower to existing list if they aren't already there
    if (!(borrower_name %in% library_system[[book_title]])) {
      library_system[[book_title]] <<- c(library_system[[book_title]], borrower_name)
    }
  } else {
    # Create new book entry
    library_system[[book_title]] <<- borrower_name
  }
}

# --- Function: Remove Book ---
remove_book <- function(book_title) {
  library_system[[book_title]] <<- NULL
}

# --- Function: Analyze Library ---
analyze_library <- function() {
  # Calculate number of borrowers per book
  borrower_counts <- sapply(library_system, length)
  
  cat("--- Borrower Counts ---\n")
  print(borrower_counts)
  
  # Find Most and Least Borrowed
  most_borrowed <- names(borrower_counts)[which.max(borrower_counts)]
  least_borrowed <- names(borrower_counts)[which.min(borrower_counts)]
  
  cat("\nInsights:\n")
  cat("Most Borrowed Book:", most_borrowed, "(", max(borrower_counts), "borrowers)\n")
  cat("Least Borrowed Book:", least_borrowed, "(", min(borrower_counts), "borrowers)\n")
}

# --- Example Usage ---
add_borrower("The Great Gatsby", "David")
add_borrower("1984", "Eve")
remove_book("Moby Dick")
analyze_library()