@deadline_recovery
Feature: Correct a sale date from the deadline help screen
  # Synthetic dates verify navigation and recomputation, not legal counting approval.
  Scenario: Repeated corrections escape help only when the corrected date allows time
    Given I start the interview at "foreclosure_sale_postponement.yml"
    And the maximum seconds for each step is 90
    When I get to "deadline help" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | qualifies_homestead | True | |
      | occupies_home | True | |
      | dwelling_limit | True | |
      | living_owner | True | |
      | proceeding_recorded_date | 05/01/2026 | |
      | previous_postponement | False | |
      | sale_date | 01/20/2026 | |
    Then the question id should be "deadline help"
    And I should see the phrase "January 5, 2026"
    And this help screen should offer no document downloads
    When I follow the review link containing "Edit sale date"
    And I get to "deadline help" with this data:
      | var | value | trigger |
      | sale_date | 02/20/2026 | |
    Then I should see the phrase "February 5, 2026"
    And this help screen should offer no document downloads
    When I reopen this saved interview in a new tab
    Then the question id should be "deadline help"
    When I follow the review link containing "Edit sale date"
    And I get to "filing cutoff notice" with this data:
      | var | value | trigger |
      | sale_date | 08/20/2030 | |
    Then the question id should be "filing cutoff notice"
    And I should see the phrase "August 5, 2030"
    When I get to "download foreclosure forms" with this data:
      | var | value | trigger |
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
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "corrected-sale.pdf"
    And I save the instructions PDF as "corrected-instructions.pdf"
    Then the downloaded PDF "corrected-sale.pdf" should contain "August 20, 2030"
    And the downloaded PDF "corrected-instructions.pdf" should contain "August 5, 2030"
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Scheduled sale:"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | sale_date | 03/20/2026 | |
    And I tap to continue
    Then the question id should be "deadline help"
    And I should see the phrase "March 5, 2026"
    And this help screen should offer no document downloads
    When I follow the review link containing "Edit sale date"
    And I get to "download foreclosure forms" with this data:
      | var | value | trigger |
      | sale_date | 09/20/2030 | |
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "review-corrected-sale.pdf"
    And I save the instructions PDF as "review-corrected-instructions.pdf"
    Then the downloaded PDF "review-corrected-sale.pdf" should contain "September 20, 2030"
    And the downloaded PDF "review-corrected-instructions.pdf" should contain "September 5, 2030"
    And the downloaded PDF "corrected-sale.pdf" should contain "August 20, 2030"
    And the downloaded PDF "corrected-instructions.pdf" should contain "August 5, 2030"

  Scenario Outline: A correction rechecks the current cutoff boundary
    Given I start the interview at "foreclosure_sale_postponement.yml"
    And the maximum seconds for each step is 90
    When I get to "deadline help" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | qualifies_homestead | True | |
      | occupies_home | True | |
      | dwelling_limit | True | |
      | living_owner | True | |
      | proceeding_recorded_date | 05/01/2026 | |
      | previous_postponement | False | |
      | sale_date | today + 1 | |
    When I follow the review link containing "Edit sale date"
    And I get to "<screen>" with this data:
      | var | value | trigger |
      | sale_date | today + <days> | |
    Then the question id should be "<screen>"

    Examples:
      | days | screen |
      | 14 | deadline help |
      | 15 | filing cutoff notice |
      | 16 | filing cutoff notice |
