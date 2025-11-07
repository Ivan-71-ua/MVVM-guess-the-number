# PATextEditBox component

## Overview

**PATextEditBox** component extends from the native [TextEditBox](https://developer.roku.com/docs/references/scenegraph/widget-nodes/texteditbox.md) component. It has the ability to set its appearance for the focused and unfocused state. It is also possible to manually set the selected state regardless of the actual focus state. When the component is selected, the dialog will be called if specified in the corresponding field. 

## Fields:
|**Field**|**Type**|**Default**|**Access Permission**|**Description**|
|----|----|----|----|-----|
|focusedFontUri|uri|system default|READ_WRITE|Specifies the font uri when component is focused|
|unfocusedFontUri|uri|system default|READ_WRITE|Specifies the font uri when component is unfocused|
|focusedFontSize|integer|system default|READ_WRITE|Specifies the font size when component is focused|
|unfocusedFontSize |integer|system default|READ_WRITE|Specifies the font size when component is unfocused|
|focusedTextColor|color|system default|READ_WRITE|Specifies the text color when component is focused|
|unfocusedTextColor|color|system default|READ_WRITE|Specifies the text color when component is unfocused|
|focusedHintTextColor|color|system default|READ_WRITE|Specifies the color of hint text when component is focused|
|unfocusedHintTextColor|color|system default|READ_WRITE|Specifies the color of hint text when component is unfocused|
|focusedBackgroundPosterUri|uri|system default|READ_WRITE|Specifies the uri for background poster when component is focused|
|unfocusedBackgroundPosterUri|uri|system default|READ_WRITE|Specifies the uri for background poster when component is unfocused|
|enabledManualFocusStateSetting|boolean|false| READ_WRITE| Specifies that the component appearence will be set manually (regardless of whether the component is in focus or not). In this case, the component view is determined by the value of the `manualFocusState` field|
|manualFocusState|boolean|false| READ_WRITE|When `enabledManualFocusStateSetting` is set to `true`, specifies the appearence of component in focused (`manualFocusState=true`) or unfocused (`manualFocusState=false`) states|
|selected|boolean||READ_ONLY|Indicates that component has been selected. If `keyboardDialog` field is specified the corresponding dialog will be called|
|keyboardDialog|node||READ_WRITE| Specifies the dialog node that will be called when the component is selected|

## Installation

* Copy the `PATextEditBox` folder into `components` folder of your channel so that the path to the folder is `pkg:/components/PATextEditBox`.

You are now ready to use PAButton component in your channel!


## Examples of usage

```
<PATextEditBox 
    id="passwordTextEditBox" 
    focusable="true" 
    hintText="Enter password" 
    width="600"
    height="120"
    focusedFontSize="48"
    unfocusedFontSize="48"
    focusedBackgroundPosterUri="pkg:/images/focusfeedbackb.9.png"
    unfocusedBackgroundPosterUri="pkg:/images/transparentpixel.png"
    focusedTextColor="0x0000FFFF"
    unfocusedTextColor="0x333000FF"
    focusedHintTextColor="0xFF0000BB"
    unfocusedHintTextColor="0xFF000022"
    secureMode="true"
    clearOnDownKey="false"/>
```