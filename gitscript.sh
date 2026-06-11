#!/bin/bash

GITLAB_URL=""
TOKEN="glpat-XXXXXXXXXX"


# Hämta mitt användar-ID
USER_ID=$(
  curl -s \
    --header "PRIVATE-TOKEN: $TOKEN" \
    "$GITLAB_URL/api/v4/user" |
  jq -r '.id'
)

# Räkna review requests till mig
COUNT=$(
  curl -s \
    --header "PRIVATE-TOKEN: $TOKEN" \
    "$GITLAB_URL/api/v4/todos?state=pending" |
  jq "[.[] |
       select(.action_name==\"review_requested\") |
       select(any(.target.reviewers[]?; .id==$USER_ID))
      ] | length"
)

echo "$COUNT"
