If (FORM Event.code=On Clicked)

	var $path : Text
	$path:=Select document(""; "p12;pfx"; "Choose an S/MIME certificate"; 0)

	If ($path#"")
		Form.certPath:=$path
		Form.certName:=""
		updateCertStatus
	End if

End if
