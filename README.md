
# Wikipedia Places Deeplink Example

This is an example project demonstrating how to implement deeplinks for opening specific locations in the Wikipedia app.

<img src="AppIcon.png" width="150" height="150">

# Step 1 - Setup Places app

First step is to implement the basic structure of the example app.

- Add Queried URL Schemes to Info.plist to allow the app to query for installed apps.
- Create a simple UI for listing the locations and button to open them in the wikipedia app.

# Step 2 - Handle deeplink

Change the wikipedia app so the places deeplink is transformed to a NSUserActivity when the app is opened via deeplink.

- Change wmf_placesActivityWithURL to accept a URL and/or lat/lon parameters to create the NSUserActivity.
- Add helper methods to fetch the lat/lon from NSUserActivity as CLLocationCoordinate2D.

# Step 3 - Navigate based on NSUserActivity

This step will implement the logic to handle the NSUserActivity in the wikipedia app.

- First change the handling of the places NSUserActivity to use the lat/lon from the activity to show the location in the WMFAppViewController.
- Move to the map view set region to center on the lat/lon from the activity.
- Make sure the viewcontroller lifecycle is handled correctly when opening from a NSUserActivity.

# Step 4 - Refactor Places app

In step 1 I just created a very basic app to validate if the flow is working. In this step I will refactor the app to have a more solid structure.

- Create packages for Domain, Data, Presentation and Utils
- Create a basic DI container
- Add logo and launch screen
- Create APIClient and service to fetch location data from a remote source
- Create better UI for listing locations
- Create a UI form for entering name/lat/lon
- Add accessibility hints
- Create unit tests
- Final testing and polish

**App Icon designed with Claude AI**

