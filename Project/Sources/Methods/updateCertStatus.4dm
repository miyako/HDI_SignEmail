//%attributes = {"invisible":true}
// updateCertStatus -- reflect the certificate choice in the status line
// reads Form; must not be run standalone

var $certFile : 4D.File

If (Form.certName#"")

	Form.certStatus:="Will sign with the keychain certificate \""+Form.certName+"\" (options.certificateName)."

Else

	If (Form.certPath="")
		Form.certStatus:="No certificate selected."
	Else

		$certFile:=File(Form.certPath; fk platform path)
		If ($certFile.exists)
			Form.certStatus:="Will sign with "+$certFile.name+" ("+String($certFile.size)+" bytes)."
		Else
			Form.certStatus:="Certificate not found: "+Form.certPath
		End if

	End if

End if
