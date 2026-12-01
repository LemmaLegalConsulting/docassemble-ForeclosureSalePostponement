@server_clock
Feature: A saved interview rechecks the deadline across Minnesota midnight
  # The test-only wrapper changes only today(); host, browser, and database clocks stay real.
  # These outcomes describe the existing gate, not counsel approval of the cutoff rule.
  Scenario Outline: Resume after the last filing day in the same saved session
    Given the isolated interview clock is "<before>"
    Given I start the interview at "clock_resume.yml"
    And the maximum seconds for each step is 90
    When I get to "download foreclosure forms" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | qualifies_homestead | True | |
      | occupies_home | True | |
      | dwelling_limit | True | |
      | living_owner | True | |
      | proceeding_recorded_date | 05/01/2026 | |
      | previous_postponement | False | |
      | sale_date | <sale> | |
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
    When I save a download of "foreclosure_sale_postponement.pdf" as "before-midnight.pdf"
    And the isolated interview clock is "<after>"
    And I reopen this saved interview in a new tab
    Then the question id should be "deadline help"
    And this help screen should offer no document downloads
    And the downloaded PDF "before-midnight.pdf" should contain "Rosa Owner"
    When I follow the review link containing "Edit sale date"
    And I get to "download foreclosure forms" with this data:
      | var | value | trigger |
      | sale_date | <corrected> | |
    Then the question id should be "download foreclosure forms"

    Examples:
      | before | after | sale | corrected |
      | 2026-12-01T05:59:00+00:00 | 2026-12-01T06:01:00+00:00 | 12/15/2026 | 12/16/2026 |
      | 2027-07-02T04:59:00+00:00 | 2027-07-02T05:01:00+00:00 | 07/16/2027 | 07/17/2027 |
