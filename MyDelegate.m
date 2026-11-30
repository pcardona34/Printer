/* 
####################################################
### A G N o S t e p  -  Desktop - by Patrick Cardona
### (c) 2026 - pcardona34 @ Github
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Printer.app: Printer Manager
### for the Agnostep Desktop Project
### Implementation: MyDelegate.m
####################################################
*/

#import "MyDelegate.h"


@implementation MyDelegate: NSObject

/*
 * Manager: launches CUPS interface in an Xembeded Surf window
 *
 */
- (void) manager: (id) sender
{
   
    NSString *url = @"http://localhost:631/printers/";
    [NSBundle loadGSMarkupNamed: @"PrinterWindow" owner: self];
    void *ref = [printerWindow windowRef];
    NSString *parentXID = [NSString stringWithFormat:@"%p", ref];

    NSTask *bridge = [[NSTask alloc] init];
    [bridge setLaunchPath:@"/usr/local/bin/printer_socket"];
    [bridge setArguments:[NSArray arrayWithObjects:
      parentXID, @"0", @"0", @"900", @"600", url, nil]];
    [bridge launch];  

}


/* **************************************************************************** */

/*
 * Standard method to prepare the UI from the delegate: applicationDidFinishLaunching
 *
 */

- (void)applicationDidFinishLaunching:(NSNotification *)notification 
{
   //  Loading main Window
	[self manager: nil];
}

- (void)applicationWillTerminate: (NSNotification *) notification
{
	// Code to execute before the app quits to prevent a X/Gtk error
    NSLog(@"Application is about to terminate.");
    NSTask *ending = [[NSTask alloc] init];
       [ending setLaunchPath:@"/usr/bin/pkill"];
       [ending setArguments:[NSArray arrayWithObjects:
                                      @"printer_socket", nil]];
	    [ending launch];
	    NSLog(@"Ending: printer_socket was terminated.");
}

@end
