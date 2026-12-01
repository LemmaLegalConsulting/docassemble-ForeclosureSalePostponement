@edit_resume @partial_resume
Feature: Recover a partially completed saved interview
  Scenario: Reopen recording-date help and finish after finding the date
    Given I start the interview at "foreclosure_sale_postponement.yml"
    And the maximum seconds for each step is 90
    When I get to "recording date help" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | qualifies_homestead | True | |
      | occupies_home | True | |
      | dwelling_limit | True | |
      | living_owner | True | |
      | recording_date_unknown | True | |
    And I reopen this saved interview in a new tab
    Then the question id should be "recording date help"
    And this help screen should offer no document downloads
    When I follow the review link containing "Enter the recording date"
    And I get to "download foreclosure forms" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | qualifies_homestead | True | |
      | occupies_home | True | |
      | dwelling_limit | True | |
      | living_owner | True | |
      | proceeding_recorded_date | 05/01/2026 | |
      | previous_postponement | False | |
      | sale_date | today + 60 | |
      | publication_started | True | |
      | accepts_shorter_redemption | True | |
      | owner.target_number | 1 | |
      | owner[0].name.first | Rosa | |
      | owner[0].name.last | Owner | |
      | county | Ramsey | |
      | drafter[0].name.first | Sam | |
      | drafter[0].name.last | Preparer | |
      | drafter[0].address.address | 123 Example Street | |
      | drafter[0].address.city | St. Paul | |
      | drafter[0].address.state | MN | |
      | drafter[0].address.zip | 55101 | |
      | recording_date_unknown | False | |
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "partial-resumed.pdf"
    Then the downloaded PDF "partial-resumed.pdf" should contain "Rosa Owner"
    And the downloaded PDF "partial-resumed.pdf" should contain "Ramsey"
