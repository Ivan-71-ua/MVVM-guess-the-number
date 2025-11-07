# PAButton component

## Overview

This is a custom button with variety of fields. 
The icon poster inside PAButton component will be created dynamically in the only case when one of the `iconUri`, `iconUriFocused` or `iconUriUnfocused` fields is not empty.
The label component will be created dynamically in the only case when `text` field is not empty.
The `width` field defines the component width. But height of the component is calculated and depends on height of icon poster and label, padding and minimal value as
`height`=MAX(`minHeight`, `iconHeight + 2*padding[1]`, `calculatedLabelHeight + 2*padding[1]`) for `layoutDirection="horiz"` and `height`=MAX(`minHeight`, `iconHeight + labelHeight + itemSpacing + 2*padding[1]`) for `layoutDirection="vert"`.

## Fields:
|**Field**|**Type**|**Default**|**Access Permission**|**Description**|
|----|----|----|----|-----|
|width|float|210|READ_WRITE|The width of the component|
|minHeight|float|120|READ_WRITE| Minimal height of the component|
|padding|vector2D|[42, 21]|READ_WRITE|Specifies the left/right (`padding[0]`) and top/bottom (`padding[1]`) paddings in the component|
|buttonUriFocused|uri||READ_WRITE|Specifies the URI of the background image when component is focused|
|buttonUriUnfocused|uri||READ_WRITE|Specifies the URI of the background image when component is not focused|
|buttonBlendColorFocused|color|0xffffffff|READ_WRITE|Specifies the blendColor for button background image when component is focused|
|buttonBlendColorUnfocused|color|0xffffffff|READ_WRITE|Specifies the blendColor for button background image when component is not focused|
|itemSpacing|float|21|READ_WRITE|Specifies distance between icon and label if both exists|
|iconWidth|float|42|READ_WRITE|Specifies the width of icon if exists|
|iconHeight|float|42|READ_WRITE|Specifies the height of icon if exists|
|iconHorizAlign|string|center|READ_WRITE|Specifies the horizontal alignment of icon. This parameter will have applied only if icon exists and label do not exist. Available values are "left", "center", "right"|
|iconUri|uri||READ_WRITE|Specifies the URI of the icon image. If set to non-default value, the `iconUriFocused` and `iconUriUnfocused` fields are not taken into account|
|iconUriFocused|uri||READ_WRITE|Specifies the URI of the icon image when component is focused|
|iconUriUnfocused|uri||READ_WRITE|Specifies the URI of the icon image when component is not focused|
|iconBlendColorFocused|color|0xffffffff|READ_WRITE|Specifies the blendColor for icon image when component is focused|
|iconBlendColorUnfocused|color|0xffffffff|READ_WRITE|Specifies the blendColor for icon image when component is not focused|
|text|string||READ_WRITE|Specifies the text to be displayed|
|lineSpacing|float|0|READ_WRITE|If the text is displayed on more than one line, specifies the amount of additional space added between lines|
|textHorizAlign|string|center|READ_WRITE|The horizAlign field allows you to position text horizontally relative to the computed width of the label. Available values are "left", "center", "right"|
|textColor|color|0x000000|READ_WRITE|Specifies the text color for focused and unfocused states. If this field will be equal to -1 then `textColorFocused` and `textColorUnfocused` fields will define text color in corresponding states|
|textColorFocused|color|0x000000|READ_WRITE|Specifies the text color when component is focused|
|textColorUnfocused|color|0xffffff|READ_WRITE|Specifies the text color when component is not focused|
|fontSize|integer|32|READ_WRITE|Specifies the size of the text font in points|
|fontUri|uri||READ_WRITE|Specifies a TrueType or OpenType font file. Currently only font files included in the application can be specified|
|iconLabelOrder|string|IconToLable|READ_WRITE|Specifies an order of icon and label appearance. Available values are "IconToLable" and "LableToIcon", case sensitive|
|layoutDirection|string|"horiz"|READ_WRITE|Specifies the direction of layout. Available values are "horiz", "vert"|
|buttonSelected|||READ_ONLY|The buttonSelected field is set whenever the button is selected. The field should be used to call observer callback functions when the button is selected|

## Installation

* Copy the `PAButton` folder into `components` folder of your channel so that the path to the folder is `pkg:/components/PAButton`.

You are now ready to use PAButton component in your channel!
