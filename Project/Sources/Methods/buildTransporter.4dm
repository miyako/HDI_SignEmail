//%attributes = {"invisible":true}
// buildTransporter -- build the SMTPTransporter from the form values
// demonstrates the S/MIME signing options of 4D 21 R5:
//   options.certificate          .p12 (PKCS#12) file, as 4D.File or Blob
//   options.certificatePassword  password of the .p12, if required
//   options.certificateName      alternative: name of a certificate
//                                registered in the system keychain

#DECLARE($form : Object)->$transporter : 4D.SMTPTransporter

var $options : Object
$options:=New object

$options.host:=$form.host
$options.port:=Num($form.port)

If ($form.user#"")

	$options.user:=$form.user
	$options.password:=$form.password

End if

$options.acceptUnsecureConnection:=$form.acceptUnsecure

If ($form.sign)

	If ($form.certName#"")

		// sign with a certificate registered in the system keychain
		$options.certificateName:=$form.certName

	Else

		// sign with a .p12 (PKCS#12) certificate file
		$options.certificate:=File($form.certPath; fk platform path)
		If ($form.certPassword#"")
			$options.certificatePassword:=$form.certPassword
		End if

	End if

End if

$transporter:=4D.SMTPTransporter.new($options)
