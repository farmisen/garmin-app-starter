// Welcome to your Garmin Connect IQ app!
// This is the main entry point for your application.
// 
// Quick Start:
// 1. Update manifest.xml with your app details
// 2. Customize the strings in resources/strings/strings.xml
// 3. Modify MyWatchView.mc to create your UI
// 4. Run 'make simulator' then 'make run' to test
//
// Documentation: https://developer.garmin.com/connect-iq/

using Toybox.Application;
using Toybox.WatchUi;

class MyWatchApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state) {
    }

    // onStop() is called when application is exiting
    function onStop(state) {
    }

    // Return the initial view of your application here
    function getInitialView() {
        return [ new MyWatchView(), new MyWatchDelegate() ];
    }
}

function getApp() {
    return Application.getApp();
}