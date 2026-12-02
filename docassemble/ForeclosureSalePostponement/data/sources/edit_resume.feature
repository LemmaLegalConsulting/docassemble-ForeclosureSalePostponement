@edit_resume
Feature: Edits, persisted sessions, and regenerated documents
  # Expectations describe the existing supported route, not approved legal rules.
  # Fixtures are synthetic; previously downloaded copies must stay unchanged.

  Background:
    Given I start the interview at "foreclosure_sale_postponement.yml"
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

  @gate_recovery
  Scenario Outline: Correct a disqualifying edit without losing completed answers
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "<review>"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | <variable> | <blocked> | |
    And I tap to continue
    Then the question id should be "<help>"
    And this help screen should offer no document downloads
    When I follow the review link containing "<recovery>"
    And I get to "download foreclosure forms" with this data:
      | var | value | trigger |
      | <variable> | <corrected> | |
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "recovered.pdf"
    Then the downloaded PDF "recovered.pdf" should contain "Rosa Owner"
    And the downloaded PDF "recovered.pdf" should contain "Ramsey"

    Examples:
      | review | variable | blocked | help | recovery | corrected |
      | Notice recorded: | proceeding_recorded_date | 04/21/2026 | older proceeding help | Edit recording date | 04/22/2026 |
      | Sale notice published: | publication_started | False | publication help | Edit publication answer | True |
      | Sale notice published: | publication_started | None | publication help | Edit publication answer | True |
      | Agreed to 5-week redemption: | accepts_shorter_redemption | False | redemption help | Edit your choice | True |
      | Owner already postponed | previous_postponement | True | prior postponement help | Edit postponement answer | False |
      | Property and owner eligibility | qualifies_homestead | False | unsupported property or representative | Edit property answers | True |

  @county_document_edit
  Scenario: County edits regenerate output without rewriting a downloaded copy
    When I save a download of "foreclosure_sale_postponement.pdf" as "before-county.pdf"
    And I follow the review link containing "Edit answers"
    And I follow the review link containing "Property county:"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | county | Hennepin | |
    And I tap to continue
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "after-county.pdf"
    Then the downloaded PDF "after-county.pdf" should contain "Hennepin"
    And the downloaded PDF "after-county.pdf" should not contain "Ramsey"
    And the downloaded PDF "before-county.pdf" should contain "Ramsey"
    And the downloaded PDF "before-county.pdf" should not contain "Hennepin"

  @owner_document_edit
  Scenario: Owner name edits regenerate the affidavit and execution block
    When I save a download of "foreclosure_sale_postponement.pdf" as "before-owner.pdf"
    And I follow the review link containing "Edit answers"
    And I follow the review link containing "Owners:"
    And I edit owner number 1
    And I get to "review owners" with this data:
      | var | value | trigger |
      | owner[0].name.first | Elena | |
      | owner[0].name.last | Revised | |
    And I tap to continue
    Then the question id should be "foreclosure review"
    When I tap to continue
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "after-owner.pdf"
    Then the downloaded PDF "after-owner.pdf" should contain "Elena Revised"
    And the downloaded PDF "after-owner.pdf" should not contain "Rosa Owner"
    And the downloaded PDF "before-owner.pdf" should contain "Rosa Owner"

  @owner_list_edit
  Scenario: Adding and removing an owner updates names and signature lines
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Owners:"
    And I follow the review link containing "Add another"
    And I get to "review owners" with this data:
      | var | value | trigger |
      | owner[1].name.first | Luis | |
      | owner[1].name.last | Coowner | |
    And I tap to continue
    And I tap to continue
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "added-owner.pdf"
    Then the downloaded PDF "added-owner.pdf" should contain "Rosa Owner"
    And the downloaded PDF "added-owner.pdf" should contain "Luis Coowner"
    And the downloaded PDF "added-owner.pdf" should have 2 owner signature lines
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Owners:"
    And I remove owner number 2 and confirm
    And I tap to continue
    And I tap to continue
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "removed-owner.pdf"
    Then the downloaded PDF "removed-owner.pdf" should contain "Rosa Owner"
    And the downloaded PDF "removed-owner.pdf" should not contain "Luis Coowner"
    And the downloaded PDF "removed-owner.pdf" should have 1 owner signature lines

  @last_owner_guard
  Scenario: Keep at least one owner when reviewing the affidavit
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Owners:"
    Then the remaining owner should not offer removal

  @sale_document_edit
  Scenario: Sale-date edits refresh the affidavit and printable deadline instructions
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Scheduled sale:"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | sale_date | 08/20/2030 | |
    And I tap to continue
    And I save a download of "foreclosure_sale_postponement.pdf" as "before-sale.pdf"
    And I save the instructions PDF as "before-instructions.pdf"
    Then the downloaded PDF "before-sale.pdf" should contain "August 20, 2030"
    And the downloaded PDF "before-instructions.pdf" should contain "August 5, 2030"
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Scheduled sale:"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | sale_date | 09/20/2030 | |
    And I tap to continue
    And I save a download of "foreclosure_sale_postponement.pdf" as "after-sale.pdf"
    And I save the instructions PDF as "after-instructions.pdf"
    Then the downloaded PDF "after-sale.pdf" should contain "September 20, 2030"
    And the downloaded PDF "after-instructions.pdf" should contain "September 5, 2030"
    And the downloaded PDF "after-sale.pdf" should not contain "August 20, 2030"
    And the downloaded PDF "after-instructions.pdf" should not contain "August 5, 2030"
    And the downloaded PDF "before-sale.pdf" should contain "August 20, 2030"
    And the downloaded PDF "before-instructions.pdf" should contain "August 5, 2030"

  @persisted_resume
  Scenario: Reopen a completed session and regenerate edited documents
    When I save a download of "foreclosure_sale_postponement.pdf" as "before-resume.pdf"
    And I reopen this saved interview in a new tab
    Then the question id should be "download foreclosure forms"
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Property county:"
    And I get to "foreclosure review" with this data:
      | var | value | trigger |
      | county | Hennepin | |
    And I tap to continue
    Then the question id should be "download foreclosure forms"
    When I save a download of "foreclosure_sale_postponement.pdf" as "after-resume.pdf"
    Then the downloaded PDF "after-resume.pdf" should contain "Rosa Owner"
    And the downloaded PDF "after-resume.pdf" should contain "Hennepin"
    And the downloaded PDF "after-resume.pdf" should not contain "Ramsey"
    And the downloaded PDF "before-resume.pdf" should contain "Ramsey"
