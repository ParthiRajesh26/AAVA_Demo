Feature: User Registration, Password Reset, and Profile Update

  As a user, I want to manage my account so that I can access personalized features, reset my password, and keep my profile up to date.

  Scenario: User Registration
    Given a new user accesses the registration page
    When the user enters their name, email, and password
    And the system validates the email format and password strength
    Then the user is successfully registered
    And the user is redirected to the welcome page

  Scenario: Password Reset
    Given a user has forgotten their password
    When the user requests a password reset link via email
    Then the system sends a password reset link to the user's email
    And the reset link expires after 24 hours
    When the user clicks the reset link and sets a new password that meets security requirements
    Then the user's password is updated successfully

  Scenario: Profile Update
    Given a logged-in user accesses the profile update page
    When the user updates their name, email, and profile picture
    And the system validates the email format
    Then the changes are saved
    And the updated information is reflected immediately
