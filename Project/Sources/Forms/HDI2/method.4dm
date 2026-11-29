var $certFile : 4D.File

Case of

	: (FORM Event.code=On Load)

		Form.host:=""
		Form.port:="587"
		Form.user:=""
		Form.password:=""
		Form.acceptUnsecure:=False

		Form.from:="me@example.com"
		Form.to:=""
		Form.subject:="Hello from 4D 21 R5 — S/MIME signing"
		Form.body:="This email was signed by SMTPTransporter using S/MIME."+Char(Carriage return)+Char(Carriage return)+"Sent by HDI_SignEmail."

		Form.sign:=True
		Form.certPath:=File("/RESOURCES/cert/demo.p12").platformPath
		Form.certPassword:="demo"
		Form.certName:=""

		updateCertStatus

		Form.result:="1. The demo ships a self-signed certificate (Resources/cert/demo.p12, password \"demo\")."+Char(Carriage return)+"2. Fill in your SMTP server settings."+Char(Carriage return)+"3. Click Check connection or Send."

End case
