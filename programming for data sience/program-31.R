# --- Initialize ---
sports_data <- list(
  "Team A" = c(90, 85, 88),
  "Team B" = c(78, 82, 79),
  "Team C" = c(88, 92, 90)
)

# --- Function: Add Team or Score ---
add_score <- function(team_name, score) {
  if (team_name %in% names(sports_data)) {
    # Add a new score to the existing team vector
    sports_data[[team_name]] <<- c(sports_data[[team_name]], score)
  } else {
    # Initialize a new team with their first score
    sports_data[[team_name]] <<- score
  }
}

# --- Function: Remove Team ---
remove_team <- function(team_name) {
  sports_data[[team_name]] <<- NULL
}

# --- Function: Rank Teams ---
rank_performance <- function() {
  # Calculate average scores using sapply
  averages <- sapply(sports_data, mean)
  
  # Sort teams in descending order (highest score first)
  ranked_teams <- sort(averages, decreasing = TRUE)
  
  cat("--- Team Rankings (Average Scores) ---\n")
  for (i in seq_along(ranked_teams)) {
    cat(paste0(i, ". ", names(ranked_teams)[i], ": ", round(ranked_teams[i], 2), "\n"))
  }
}

# --- Example Usage ---
add_score("Team A", 95)
add_score("Team D", 82)
remove_team("Team B")
rank_performance()