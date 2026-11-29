//%attributes = {"invisible":true}
// showCode -- the Show code button logic; reads Form

var $cr : Text
$cr:=Char(Carriage return)

var $lines : Collection
$lines:=New collection

If (Form.certName#"")

	$lines.push("var $options : Object")
	$lines.push("$options:=New object")
	$lines.push("")
	$lines.push("// sign with a certificate registered in the system keychain")
	$lines.push("$options.certificateName:=\""+Form.certName+"\"")
	$lines.push("")
	$lines.push("var $transporter : 4D.SMTPTransporter")
	$lines.push("$transporter:=4D.SMTPTransporter.new($options)")

Else

	$lines.push("var $options : Object")
	$lines.push("$options:=New object")
	$lines.push("")
	$lines.push("// SMTP server")
	$lines.push("$options.host:=\""+Form.host+"\"")
	$lines.push("$options.port:="+Form.port)
	$lines.push("")
	$lines.push("// S/MIME signing (4D 21 R5)")
	$lines.push("$options.certificate:=File(\""+Form.certPath+"\")")
	$lines.push("$options.certificatePassword:=\""+Form.certPassword+"\"")
	$lines.push("")
	$lines.push("var $transporter : 4D.SMTPTransporter")
	$lines.push("$transporter:=4D.SMTPTransporter.new($options)")

End if

Form.result:=$lines.join($cr)
