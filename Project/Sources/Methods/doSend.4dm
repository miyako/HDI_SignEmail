//%attributes = {"invisible":true}
// doSend -- the Send button logic; reads Form

If ((Form.host="") | (Form.to=""))

	Form.result:="Enter at least an SMTP host and a recipient."

Else

	Form.result:="Sending…"

	ON ERR CALL("ErrorTrap")
	var $transporter : 4D.SMTPTransporter
	$transporter:=buildTransporter(Form)

	var $email : Object
	$email:=New object
	$email.from:=Form.from
	$email.to:=Form.to
	$email.subject:=Form.subject
	$email.textBody:=Form.body

	var $status : Object
	$status:=$transporter.send($email)
	ON ERR CALL("")

	If ($status.success)

		If (Form.sign)
			Form.result:="Sent."+Char(Carriage return)+"The message was signed with S/MIME."
		Else
			Form.result:="Sent."+Char(Carriage return)+"The message was NOT signed (the Sign checkbox is off)."
		End if

	Else

		Form.result:="Send failed:"+Char(Carriage return)+JSON Stringify($status; *)

	End if

End if
