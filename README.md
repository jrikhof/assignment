
# Step 1

First step is to implement the basic structure of the example app.

- Add Queried URL Schemes to Info.plist to allow the app to query for installed apps.
- Create a simple UI for listing the locations and button to open them in the wikipedia app.

# Step 2

Change the wikipedia app so the places deeplink is transformed to a NSUserActivity when the app is opened via deeplink.

- Change wmf_placesActivityWithURL to accept a URL and/or lat/lon parameters to create the NSUserActivity.
- Add helper methods to fetch the lat/lon from NSUserActivity as CLLocationCoordinate2D.