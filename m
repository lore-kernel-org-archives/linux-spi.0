Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136664;
	b=n8SQVGZ2QSol9ozFKd+Q3fWL1LT+IOpppB903DEXXzoDtrK/tOIJ1B5yUujAtA32wfiq
	 jYipaDiBw7jGzuFOsiXy+q0bbdi0f0l91v9Yxfi1xQMz8rlV7GtpxjSR3AWAy5JYwwhQI
	 EikMkXe5cRtQMFwhLFxfbe3l6OihQZ8oLLXFq41pO/C3h+CinAFrnESwuxOuiIrhgIBxm
	 uM+6Ayk0xv0WjIzjnU/WZv67V3i6Is8jAYZkVdeSJ1LxyEisdZMWPw1aqNerfNLNBenSm
	 LElbXnFTx1Bc/lOT1SVFPRyx9EjwjAsOovDGdiIPqmXMn3R4HvGsANroUzlTlC5HAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136664;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Content-Language:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=BVZpDzMcDwDA9z9Hp1yQ3UOcW8b9UjKQq3rthOiQpHs=;
	b=TqWnd5eF2QYohKRoODaM+Ul7aDRasbYcXHjIPV5r2xP/LmTHGuwnp3g98eu0NQ8Idkdx
	 fs22gpMU3wmm7BMzBaAziPK6YwfBVsNDhK0crFwrDL/pPWiSmutYW4A/a6VcMtTPMoKH+
	 doqU/96ciyqiP1r8BJe5A+DlZNkzb24rdfWcNiNzLGZO781xGxx51LmcMj2MExr+xVnZa
	 XXhHQsDFBcxose8NS9Gqn2u41W8NwSF3ZeBorNE5Q0qWP9aiNzSktnd7BaJCaEU8pzrEP
	 4zO2R2vTZ4yIOeiW1/X7Ak8/zUHgtXYuS8hY1uE/W3kCTiVOGlt+BZD3zGK9tDDEDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="DtzER/qH";
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BC7606A335
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 14:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BC7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DtzER/qH
DKIM2-Signature:  i=1; m=1; t=1796136661;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:H2RVBID2dbGuijuuu6XDj5KtPdgQ
   aJEAPy+twadFLwYTLFO7YIEgv9ZHXnn7PdAqEcA/BM/+UX8KJyLWsbvNwND86zT+13GYGTNn05L
   ozWV8CSJ1/CX1XlgD8peqnnGhLiizrGSosThruzaaYh++3gp7+L+LDBuvzAH0zXvr19AOBAW/Fy
   cwctLLD4FYyxtGzoyEiTxdI4oA3QbPGr4h32YzAwsjpHI6udtoW4ty54KJOLJWoGyHHns14xQl/
   ttdOA9yaf72LNVZI5rlfov1uPX2Wk+1CRwgSsGLfs8ePnwRN+LbArdKtdWLnfpKhEXjYnzBxPW7
   4xwjJ8j4+F7mbA==;
Message-Instance:  m=1;
 h=sha256:
   AK7E7/90ZgMJv90YBLuwWTkl6CeT7oooZS/gUuUvNpc=:
   kIWANi3frGvdSETLbA4DPQkUQMVW3DhCTvUBBDzyywU=,
  sha512:
   fR3IbIFf4TcOTcBNra1Dfie762jxrcyCIujth5frvbB8mM6jO/4gRhTaCzG/oNcZfa+Nc48iDR8i3s7u/TRkHg==:
   Vo4NNQeJ6wE/P0rgNUcCL8iERR8d2mgmoLvC6r17Fh/VmM9Afhb0ox7XXtGgkv32tbHpLU5DknUhqGroBMDcHg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796136631; x=1796741431; i=markus.elfring@web.de;
	bh=BVZpDzMcDwDA9z9Hp1yQ3UOcW8b9UjKQq3rthOiQpHs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=DtzER/qHlLbnfHKJ0KYRZiYdYEWamZLusC874rRs1UrJ6w88IkHQkGlKngVI2uLU
	 DkDHov58e2IkrPihNuWHERkrZgwkGDWLQLc2GLBzx3A4Ix+5HvwXuC0S496kTnAsO
	 2/VVzYBjQONqM4dEgFNOojLobgO8cK56bfV+L8m51lFborew6iCfQJO2LawSbL56r
	 V6S68m2L6pEHTNcz8awiW+po5ICOObxdoUwiH+bCA8AeexU/O/9HcQCHTEOUQDCsQ
	 u2jUN89C/3huMBfdo5yDgoD9FN+u59NQ5Czi9mlMeIHZB5pw/wXnUReJmf8+gOTcm
	 9GKj07cWDY2NaQ86MA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mmyr7-1yEuzw1xup-00fQ1E; Tue, 01
 Dec 2026 15:50:31 +0100
Message-ID: <83e736b7-0137-4a7f-824c-51f79817f74d@web.de>
Date: Tue, 1 Dec 2026 15:50:29 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>,
 Yang Yingliang <yangyingliang@huawei.com>
Content-Language: en-GB, de-DE
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Jiawen Liu <1298662399@qq.com>
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [PATCH] spi: spi-pci1xxxx: Add error handling in
 pci1xxxx_spi_suspend()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uKFd8oxtZqEXk0OtzBfUH8DSqMZSBe1L0VQHgnu0FlauGzguNAD
 Dz4p4RbpnNeTuqUSetZyMu1kNJB7atgP/L7vEOGOVTnLDT8podqNstXwlrpDvLEzHKRVO/Y
 Ew3jqi4ysuBSHHjvb6F/Yhp4To3K3VPeGKYbSyfM1zQRTiSyk0PcebZOwyx6o4+ue1Xbedc
 OZbRZOMDkgH3hio/OTeZw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:yqhDNEE3qzw=;Q31OAwQM3MgNLHEVj8yfNJN9UdX
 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

From: Markus Elfring <elfring@users.sourceforge.net>
Date: Tue, 1 Dec 2026 15:38:28 +0100

A return value from a spi_controller_suspend() call was ignored in this
function implementation.
This issue was detected by using the Coccinelle software.

Thus add error detection and the corresponding exception handling.

Fixes: f9977bb164a26d3bec31cdaf04865accf97e4353 ("spi: mchp-pci1xxxx: swit=
ch to use modern name")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
=2D--
 drivers/spi/spi-pci1xxxx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed823a..2c37ff2a8953 100644
=2D-- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -1061,6 +1061,7 @@ static int pci1xxxx_spi_suspend(struct device *dev)
 	struct pci1xxxx_spi *spi_ptr =3D dev_get_drvdata(dev);
 	struct pci1xxxx_spi_internal *spi_sub_ptr;
 	u32 reg1 =3D SPI_SUSPEND_CONFIG;
+	int rc;
 	u8 iter;
=20
 	for (iter =3D 0; iter < spi_ptr->total_hw_instances; iter++) {
@@ -1071,7 +1072,10 @@ static int pci1xxxx_spi_suspend(struct device *dev)
=20
 		/* Store existing config before suspend */
 		store_restore_config(spi_ptr, spi_sub_ptr, iter, 1);
-		spi_controller_suspend(spi_sub_ptr->spi_host);
+		rc =3D spi_controller_suspend(spi_sub_ptr->spi_host);
+		if (rc)
+			return rc;
+
 		writel(reg1, spi_ptr->reg_base +
 		       SPI_MST_EVENT_MASK_REG_OFFSET(iter));
 	}
=2D-=20
2.56.1

