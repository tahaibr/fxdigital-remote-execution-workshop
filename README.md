# FX Digital Remote Execution Workshop

Welcome to the FX Digital Remote Execution Workshop! In this workshop, you will learn how to build an interactive test case to run on iPlayer using FX Digital's Test Automation Service.

## Pre-Requisite

Make sure you have installed the Remote Execution CLI:

- [Remote Execution CLI Documentation](https://fxd-qa.pages.fxdigital.uk/remote-execution-service/wiki/)

```bash
/bin/bash -c "$(curl -fsSL https://remote-execution-cli.wearefx.uk/production/stable/install.sh)"
```

Once installed, you must authenticate the CLI by running the configure command and following the prompts to enter your user ID and API key:

```bash
re configure
```

## Workshop Guide: Building Your First Test Case

We will be building our test case in `features/trial.feature`. Our goal is to write a script that opens the application, navigates the UI, and verifies a video is playing.

### Step 1: Setting up the Scenario

Open `features/trial.feature` and let's start with a basic structure. Every test needs a Feature and a Scenario. We will start by loading the landing page.

```gherkin
Feature: Simple Test

    Background:
        Given the user loads the "landing" page

    @0001
    Scenario Outline: Basic navigation
        # We will add our steps here
```

### Step 2: Grabbing Evidence

As you write your test steps and run them using the remote execution CLI, you might want to see what is happening on the device.

Use the following command to grab the execution evidence (like screenshots and logs) while building your test step:

```bash
re evidence -r <run-id>
```

_Note: Replace `<run-id>` with the ID of your current remote execution run._

### Step 3: Navigating the App (When in doubt, wait and capture!)

If you are unsure about the results of your navigation steps, it is highly encouraged to add wait steps and take screenshots to see what the application state is by looking at the execution evidence. Use these commands:

```gherkin
        Then the user waits "5" seconds
        Then the user takes a screenshot
```

Let's enter the app and load the home page:

```gherkin
        Then the user presses the "enter" button
        Then the user loads the "home" page
```

### Step 4: Exploring the Sidebar

Now let's expand the sidebar and navigate down through its items. We'll verify elements are focused as we move.

```gherkin
        Then the user presses the "left" button
        And the "sidebar-expanded" element is visible
        And the user presses the "down" button "2" times
        Then the "channels-focussed" element is visible
```

### Step 5: Continuing Navigation

Let's keep going down the sidebar until we reach the settings, then close the sidebar.

```gherkin
        And the user presses the "down" button "2" times
        Then the "search-focussed" element is visible
        And the user presses the "down" button "2" times
        And the "settings-focussed" element is visible
        And the user presses the "right" button
        Then the "sidebar-expanded" element is not visible
```

### Step 6: Finalizing the Test

Finally, we'll press enter a few times to start a video and verify it's playing.

```gherkin
        Then the user presses the "enter" button "3" times
        Then the user verifies the video is playing
```

### Final Result

When you're done, your `features/trial.feature` should look exactly like this:

```gherkin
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
```

Congratulations! You've successfully built an automated test case. You can use the Remote Execution CLI to run this feature file and see your automation in action. Remember to check your evidence if things don't go as expected!
