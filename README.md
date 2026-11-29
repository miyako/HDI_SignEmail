![version](https://img.shields.io/badge/version-21%20R5-3B69E9)
![platform](https://img.shields.io/static/v1?label=platform&message=mac-arm%20%7C%20mac-intel%20%7C%20win-64&color=blue)

# HDI_SignEmail

![banner](Resources/Images/banner.png)

*Banner image from the [4D blog post](https://blog.4d.com/smtptransporter-signing-emails-with-s-mime/).*

[日本語](#日本語) | [English](#english)

---

## 日本語

### このデモでわかること

4D 21 R5 の `SMTPTransporter` は、送信するメールに S/MIME 署名を添付できるようになりました。このデモでは、署名付きメールを送るための 3 つのトランスポーターオプションを紹介します。

- `options.certificate` — `.p12` (PKCS#12) 証明書ファイルを `4D.File` または Blob で指定
- `options.certificatePassword` — `.p12` のパスワード
- `options.certificateName` — macOS のキーチェーンに登録した証明書を名前で指定（ブログ記事には載っていない 2 つ目の署名方法）

### はじめかた

1. このリポジトリをクローンします。
2. `Project/HDI_SignEmail.4DProject` を 4D 21 R5 以降で開きます。
3. スプラッシュフォームが表示されたら **Demo** ボタンをクリックします。

データファイルは不要です（`--dataless` 相当で動作します）。同梱の証明書 `Resources/cert/demo.p12` のパスワードは `demo` です。

### デモの進めかた

1. **SMTP server** にご自身の SMTP サーバー（ホスト・ポート・認証情報）を入力します。
2. **Message** に宛先と本文を入力します。
3. **S/MIME signature** で署名の方法を選びます。
   - チェックを外すと署名なしで送信されます（比較用）。
   - `.p12` ファイルを選ぶか、キーチェーンの証明書名を入力します（両方入力した場合はキーチェーンが優先）。
4. **Check connection** でトランスポーターの設定だけを確認できます。
5. **Show code** で、今のフォームの状態に対応するコードを Result 欄に表示します。
6. **Send** で送信します。成功すると「The message was signed with S/MIME.」と表示されます。

受信側（Apple Mail や Outlook など）では署名バッジが表示されます。ただし証明書が自己署名のため、受信者がこの証明書を信頼していない場合は「信頼できない署名」として扱われます。無料の S/MIME 証明書は Actalis などで発行できます（ブログ記事を参照）。

### しくみ

- `Methods/buildTransporter.4dm` がフォームの値から `$options` を組み立て、`4D.SMTPTransporter.new($options)` を返します。署名まわりのコードはここだけです。
- `Methods/doCheckConnection.4dm` と `Methods/doSend.4dm` がボタンの実際の処理です。フォームオブジェクトメソッドは `On Clicked` を判定して呼び出すだけの薄いラッパーで、ロジックはヘッドレスからも呼び出せます。
- スプラッシュフォーム（`Forms/HDI`）とデモフォーム（`Forms/HDI2`）のラベルは `Resources/en.lproj/*.xlf` でローカライズされています。

### 証明書を作り直すには

同梱の `demo.p12` はデモ用の自己署名証明書（架空の組織名、有効期限 10 年）です。作り直すには:

```sh
cd Resources/cert
sh make-demo-cert.sh
```

パスワードは `demo` に固定されています。変更する場合は `make-demo-cert.sh` 内の `-passout` と、フォームの既定値（`Forms/HDI2/method.4dm` の `Form.certPassword`）を合わせて変更してください。

---

## English

### What it demonstrates

From 4D 21 R5, `SMTPTransporter` can sign outgoing emails with S/MIME. The demo shows the three transporter options involved:

- `options.certificate` -- a `.p12` (PKCS#12) certificate file, as `4D.File` or Blob
- `options.certificatePassword` -- the `.p12` password
- `options.certificateName` -- a certificate registered in the macOS keychain, by name (a second signing path the blog post does not mention)

### Key commands

| API | Role |
|---|---|
| [`4D.SMTPTransporter.new()`](https://doc.4d.com/) | create the transporter from an options object |
| [`transporter.checkConnection()`](https://doc.4d.com/) | validate the server settings without sending |
| [`transporter.send()`](https://doc.4d.com/) | send the email; returns a status object with `success` |
| `options.certificate` | `.p12` certificate as `4D.File` or Blob |
| `options.certificatePassword` | password of the `.p12` |
| `options.certificateName` | name of a keychain-registered certificate (macOS) |

### Requirements

- 4D 21 R5 or later (the demo checks `Application version` on startup).
- No data file: the project runs without one.
- An SMTP server you are allowed to send from (the demo prefills `smtp.example.com`; **Check connection** works against any host without sending).
- macOS, to try the `certificateName` (keychain) path.

### Getting started

Clone the repository and open `Project/HDI_SignEmail.4DProject` with 4D 21 R5 or later. The splash form opens; click **Demo**.

The bundled certificate `Resources/cert/demo.p12` is self-signed and its password is `demo`.

### Running the demo

1. Fill in **SMTP server** with your host, port and credentials.
2. Fill in **Message** (recipient, subject, body).
3. In **S/MIME signature**, untick **Sign this email** to send unsigned for comparison, or pick a signing certificate: a `.p12` file, or a keychain certificate name (the keychain wins when both are set).
4. **Check connection** validates the transporter options only.
5. **Show code** writes the code that matches the current form state into the Result area.
6. **Send** delivers the message and reports whether it was signed.

Recipients see the signed badge in Apple Mail or Outlook, but because the bundled certificate is self-signed, the signature shows as untrusted unless the recipient trusts the certificate. Free S/MIME certificates are available from Actalis (see the blog post).

### How it works

- `Methods/buildTransporter.4dm` builds `$options` from the form values and returns `4D.SMTPTransporter.new($options)`; the signing options are all in this one method.
- `Methods/doCheckConnection.4dm` and `Methods/doSend.4dm` hold the button logic; the form object methods are thin `On Clicked` wrappers, so the logic can also be driven headlessly.
- Labels on both forms (`Forms/HDI`, `Forms/HDI2`) are localised through `Resources/en.lproj/*.xlf`.

### Points of interest

- `Methods/buildTransporter.4dm` -- the three signing options and when each applies.
- `Forms/HDI2/ObjectMethods/btnCode.4dm` -- the code snippet the demo shows for each signing path.
- `Resources/cert/make-demo-cert.sh` -- regenerates the demo certificate with OpenSSL.

### Rebuilding the certificate

The shipped `demo.p12` is a self-signed demo certificate (fictitious organisation, 10-year validity). To rebuild it:

```sh
cd Resources/cert
sh make-demo-cert.sh
```

The password is fixed to `demo`; if you change it in the script, also change the default `Form.certPassword` in `Forms/HDI2/method.4dm`.

### References

- Blog post: [SMTPTransporter -- signing emails with S/MIME](https://blog.4d.com/smtptransporter-signing-emails-with-s-mime/)
- 4D documentation: [doc.4d.com](https://doc.4d.com/)
- HDI index: [miyako/4d-hdi](https://github.com/miyako/4d-hdi)

### Screenshots

Splash:

![splash](docs/images/splash.png)

Demo form:

![demo](docs/images/demo.png)
