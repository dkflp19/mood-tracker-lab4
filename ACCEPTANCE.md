# Form validation: acceptance criteria

1. Given no score is selected, when I tap Save entry, then "Choose a score from 1 to 10"
   appears and nothing is added to the history.
2. Given a note of exactly 2000 characters, when I save, then the entry is added.
3. Given a note of 2001 characters, when I save, then "Keep the note to 2000 characters
   or fewer" appears and nothing is added.
4. Given a score and a note with spaces around it, when I save, then the note is saved
   trimmed and the form is cleared.
