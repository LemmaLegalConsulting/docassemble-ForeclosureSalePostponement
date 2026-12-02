@lifecycle_probe
Feature: Browser isolation and cleanup failure reporting
  # Test-only browser faults; no application answers or clocks are replaced.
  @tab_cleanup
  Scenario: Leave tabs whose individual close calls never resolve
    Given I start the interview at "foreclosure_sale_postponement.yml"
    When I leave unclosable tabs for the cleanup regression

  @tab_cleanup
  Scenario: Start with a different browser after the unclosable tabs
    Given I start the interview at "foreclosure_sale_postponement.yml"
    Then the cleanup regression should have a fresh browser

  @cleanup_failure
  Scenario: A stalled browser shutdown must fail its cleanup hook
    Given I start the interview at "foreclosure_sale_postponement.yml"
    When I make browser shutdown stall for the cleanup regression
