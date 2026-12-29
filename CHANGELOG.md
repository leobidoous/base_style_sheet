## 1.8.6

* Dark mode: `CustomButton` uses a readable foreground per button type in dark; `CustomAppBar` uses `onPrimary` for text/icons when the background is the primary color in dark
* `CustomShimmer`: optional `baseColor` and `highlightColor`; light defaults unchanged
* `CustomDivider`, `InAppNotificationBanner` and `CustomPinBox`: dark-mode colors (light unchanged)

## 1.8.0

* `CustomPinField` rewritten on top of `CustomInputField`, dropping the `pinput` dependency. Same public API; a single hidden input drives the boxes, so typing, paste, SMS one-time-code autofill and backspace behave like a regular field
* Add `textStyle`, `showCursor` and `cursorColor` to `CustomInputField`
* Export `PdfDocument`, `PdfCompressionLevel` and `PdfCrossReferenceType` from `syncfusion_flutter_pdf`, so apps can recompress PDFs without depending on it directly
* Upgrade dependencies: file_picker 13.4.1, flutter_svg 2.5.0, fluttertoast 10.0.3, flutter_cache_manager 3.5.0, cached_network_image 4.0.7, syncfusion_flutter_pdfviewer 35.2.13

## 1.7.3

* Fix `CustomPinField` throwing "No Material widget found": pinput 7 depends on the decoupled `material_ui` `Material`, which doesn't see the `flutter/material` one used by this package. Pin pinput to ^6.0.2 until the package migrates to `material_ui`

## 1.7.2

* Fix `CustomDropdown` with dynamic search: the list now opens in the loading state instead of flashing empty or showing the previous items
* Fix duplicated items when searching while a request is loading: `PagedListController` discards responses from superseded requests
* Add `PagedListController.prepareNewRequest` to reset the controller and report loading until the next fetch
* Upgrade dependencies: file_picker 13.3.0, flutter_cache_manager 3.4.6, syncfusion_flutter_pdfviewer 35.1.42

## 1.7.1

* Fix `CustomDropdown` showing a loading state on open for static `items`: the list is now filled directly, search filters synchronously and the list reloads automatically when `items` changes
* Stop versioning locally generated test, coverage and Sonar reports
* Add graphify knowledge graph and Claude Code project settings

## 1.4.5

* Upgrade dependencies to latest versions

## 1.4.4

* Upgrade dependencies to latest versions

## 1.4.3

* Upgrade dependencies to latest versions
* Update package dependencies for improved stability

## 1.4.2

* Upgrade major dependencies to latest versions
* Update Syncfusion PDF Viewer from 30.2.5 to 31.1.20 with improved PDF handling
* Update Fluttertoast from 8.2.12 to 9.0.0 with better toast notifications
* Fix CustomButton foregroundColor property that was causing visual issues
* Improve CustomAlert button parameter order for better consistency
* Enhance CustomSnackBar and CustomTooltip with GlobalKey support for better widget identification
* Fix CustomDropdown keyboard handling and positioning improvements
* Update CustomExpansion with new animation properties (isExpanded, isAnimating, isDismissed)
* Upgrade multiple dependencies including file_picker, image_picker, and webview components
* Update Flutter SVG from 2.2.0 to 2.2.1 with performance improvements
* General dependency updates for better compatibility and security

## 1.4.1

* Update Custom Button
* Upgrade dependencies

## 1.4.0

* `BREAKING FEAT`: Bump flutter version to 3.35.1

## 1.3.37

* Upgrade dependencies
* Update CustomListTile style;
* chore: update version to 1.3.37;

## 1.3.36

* Add borderRadius to CustomDropdown;
* chore: update version to 1.3.36;

## 1.3.35

* chore: update version to 1.3.35 and modify CHANGELOG; 
* refactor CustomBottomSheet and CustomDialog for improved functionality; 
* enhance CustomTooltip and InputLabel with new features

## 1.3.34

* Update CustomDropDown
  * Add validation error style

## 1.3.33

* Update CustomDropDown

## 1.3.32

* Update PagedLisController
* Update CustomDropDown
* Upgrade dependencies

## 1.3.31

* Update PagedLisView: Add allowRefresh arg

## 1.3.30

* Update CustomDivider

## 1.3.29

* Update PagedLisController
* Update CustomAlert
* Upgrade dependencies

## 1.3.28

* Update PagedLisController
* Upgrade dependencies

## 1.3.27

* Update CustomBottomSheet

## 1.3.26

* Fix PagedListView reverse logic
* Update widgets and upgrade dependencies
  * CustomRefreshIndicator
  * CustomScrollContent
  * CustomSnackBar
  * CustomWebView
  * 
## 1.3.25

* Update CustomBottomSheet
  * Add: CustomBottomSheetCloseMode

## 1.3.24

* Fix webview_flutter_wkwebview version to fix iOS crash

## 1.3.23

* Upgrade webview_flutter_wkwebview version
* Add headers param to web_view plugin 

## 1.3.22

* Fix webview_flutter_wkwebview version to fix iOS crash

## 1.3.21

* Upgrade dependencies

## 1.3.20

* Update pdf viewer

## 1.3.19

* Update icon size
* Add paged list mode

## 1.3.18

* Upgrade package dependencies

## 1.3.17

* Upgrade package dependencies

## 1.3.16

* export cached_network_image

## 1.3.15

* Add autovalidateMode attr to CustomDropdown

## 1.3.14

* Add padding in CustomDropdown

## 1.3.13

* Fix CustomRefreshIndicator clipBehavior

## 1.3.12

* Add validator in CustomDropdown
* Add duration attr to CustomSnackBar

## 1.3.11

* Add attr to CustomInputField

## 1.3.10

* Update CustomDropdown
* Add enabled attr to CustomRadioTile

## 1.3.9

* Fix BottomSheetAlert
* Update CustomDropdown

## 1.3.8

* Add CustomPhotoView show
* Update CustomPdfView show
* Change default CustomSnackBar padding

## 1.3.7

* Upgrade dependencies

## 1.3.6

* Update BottomSheetAlert

## 1.3.5

* Update BottomSheetAlert

## 1.3.4

* Update BottomSheetAlert
  
## 1.3.3

* Update CustomDropdown
* Update BottomSheetAlert

## 1.3.2

* Fix CustomInputField 
* Update RowLabelValueShimmer
 
## 1.3.1

* Add onClose into CustomBottomSheet
* Add onClose into CustomDialog

## 1.3.0

* Upgrade version

## 1.2.9

* Fix disposable paged list controller
* Fix custom wrap

## 1.2.8

* Upgrade dependencies

## 1.2.7

* Update custom app bar widget 
* Change custom expansion

## 1.2.6

* Update custom card widget 

## 1.2.5

* Update CustomDropdown
* Update dialog and bottom sheet route names

## 1.2.4

* Fix cached image view

## 1.2.3

* Add button alignment

## 1.2.2

* Add cache manager
* Fix refresh indicator
* Update app bar

## 1.2.1

* Update CustomAppBar
* Update AppBarButtom
* Update CustomRadioTile

## 1.2.0

* Upgrade dependencies

## 1.1.4

* Update PagedListView

## 1.1.3

* Update CustomDropdrown
* Update PagedListView
* Update ImageView

## 1.1.2

* Fix CustomDropdrown

## 1.1.1

* Add example

## 1.1.0

* BREAK_CHANGES: Upgrade flutter version to 3.22.0

## 1.0.21

* Fix CustomDropdrown

## 1.0.20

* Fix CustomDropdrown

## 1.0.19

* Fix CustomDropdrown

## 1.0.18

* Update AppBarButton
* Add errorBuilder in CustomImage

## 1.0.17

* Update CustomExpansion
* Update CustomRequestError

## 1.0.16

* Update CustomLoading
* Update CustomAppBar

## 1.0.15

* Upgrade dependencies

## 1.0.14

* Remove unused params

## 1.0.13

* Remove unused params
* Add translations

## 1.0.12

* Remove unused params

## 1.0.11

* Rename params into CustomDropdrown

## 1.0.10

* Add BorderSide to CustomInputField
* Add parentRender to CustomDropdrown
* Update onTap params into CustomExpansion

## 1.0.9

* Fix CustomInputField

## 1.0.8

* Fix CustomInputField
  
## 1.0.7

* Update CustomInputField and CustomButton
  
## 1.0.6

* Update ColumnLabelValue

## 1.0.5

* Add ColumnLabelValue

## 1.0.4

* Update CustomWrap
  
## 1.0.3

* Add headers to CustomImage
* Remove required field into PagedListView
  
## 1.0.2

* Remove unused asset
* Update CustomRefreshIndicator
  
## 1.0.1

* Update dependencies and improve documentation

## 1.0.0

* Release production version
