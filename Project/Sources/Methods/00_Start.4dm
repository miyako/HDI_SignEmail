#DECLARE($params : Object)

var $title : Text
var $window; $left; $top; $right; $bottom : Integer

If (Count parameters=0)
	// always hop to the application process first; the "already open?" check
	// must run in worker 1, never in the caller (see the 4dstartup skill)
	CALL WORKER(1; Current method name; {})
	return
End if

// worker 1 from here on: already open? bring it to the front instead of opening a duplicate
$title:=""  // the splash is a title-less card window
ARRAY LONGINT($windows; 0)
WINDOW LIST($windows)
var $i : Integer
For ($i; 1; Size of array($windows))
	$window:=$windows{$i}
	If (Window process($window)=Current process) && (Get window title($window)=$title)
		GET WINDOW RECT($left; $top; $right; $bottom; $window)
		SET WINDOW RECT($left; $top; $right; $bottom; $window)
		return
	End if
End for

SET MENU BAR(1)

var $options : Object
$options:=New object

$options.title:=Localized string("HDI_Title")
$options.info:=Localized string("HDI_Info")
$options.blog:="https://blog.4d.com/smtptransporter-signing-emails-with-s-mime/"
$options.minimumVersion:="2150"  // 2150 = 21 R5
//$options.license:=4D View license  // only if the demo needs one

$window:=Open form window("HDI"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $window)
DIALOG("HDI"; $options; *)
