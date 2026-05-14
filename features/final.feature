Feature: Simple Test

    Background:
        Given the user loads the "landing" page

    @0001
    Scenario Outline: Basic navigation
        Then the user presses the "enter" button
        Then the user loads the "home" page
        Then the user presses the "left" button
        And the "sidebar-expanded" element is visible
        And the user presses the "down" button "2" times
        Then the "channels-focussed" element is visible
        And the user presses the "down" button "2" times
        Then the "search-focussed" element is visible
        And the user presses the "down" button "2" times
        And the "settings-focussed" element is visible
        And the user presses the "right" button
        Then the "sidebar-expanded" element is not visible
        Then the user presses the "enter" button "3" times
        Then the user verifies the video is playing