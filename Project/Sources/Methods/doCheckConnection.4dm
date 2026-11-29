//%attributes = {"invisible":true}
// doCheckConnection -- the Check connection button logic; reads Form

If (Form.host="")

	Form.result:="Enter an SMTP host first."

Else

	Form.result:="Connecting to "+Form.host+"…"

	ON ERR CALL("ErrorTrap")
	var $transporter : 4D.SMTPTransporter
	$transporter:=buildTransporter(Form)
	var $status : Object
	$status:=$transporter.checkConnection()
	ON ERR CALL("")

	If ($status.success)

		Form.result:="Connected to "+Form.host+":"+Form.port+"."+Char(Carriage return)+"The transporter options are valid."

	Else

		Form.result:="Connection failed:"+Char(Carriage return)+JSON Stringify($status; *)

	End if

End if
