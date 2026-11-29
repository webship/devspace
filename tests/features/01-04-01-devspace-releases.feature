Feature: The releases of Dev Space
  As one of the people of the space
  I want to read what changed in a release, on its page
  So that I know what goes out, and what the Dev guide answers from

  # The two @alone scenarios describe Dev Space without Test Space: on a site
  # with both, the release and the dashboard list the test runs and defects.
  @alone
  Scenario: A release shows its project, its status and what changed
    Given I am a logged in user with the "Developer" user
     When I go to "/releases"
      And I click "Customer portal 1.5.0"
     Then I should see "What changed"
      And I should see "Sign in with a one-time code sent by email."
      And I should see "In testing"
      And I should not see "Test runs and defects"

  @alone
  Scenario: The team's dashboard has a place for the test runs and defects of Test Space
    Given I am a logged in user with the "Project lead" user
     When I go to "/"
     Then I should see "Test runs and defects"
      And I should see "No test runs or defects yet: Test Space records them."

  Scenario: A client does not see the team's people
    Given I am a logged in user with the "Dev client" user
     When I go to "/team"
     Then I should see "No team members yet."
      And I should not see "Maya Lindqvist"
