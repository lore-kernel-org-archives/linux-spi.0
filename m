Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961871;
	b=Tcb0HHOQcZBYL9yOWtJc4BagxcO68+Hs5FXpC9Sqh4eRtoq8OpBBfwguWj5XGphb9r7H
	 +anV1CG+JUAz7zbSNwcrzomgaUZ1MVimO0n3qkTDo0/KPhMKDHKsTfKEsdgvdJWV9pHTS
	 naDrXjvncxp1Nbt1EuQjYGFQ8DpC9BgvOw40X79JnBQBAej/18qLrSNSYtwoU1I5eEWqt
	 /DYLFeA46AS6PfnMVpcdPg/hBl+BzLTe+CxD96FRml4ynBoM3fGLyO/XogTlOkDIKNj8Q
	 IsgfdggRvcVUWGmII8y3648DuQovbmBO/z4pORHTh1EoN6jx9bPQHbYn1uJ2vQe87OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961871;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=imMVS1GGxFqX9mnp8lWzSxawqG2dIbB1jCjCHzktM4E=;
	b=Pim4KN/BEMD2w+Tg3NWpPWkZAipZTlAT2sbn2oT6eSIEeNimh7H97wK+9XX7SSj6FOf0
	 tj1cIroNXKW/Pw/Yyd8qWIkCzQsLioBC2/cqFezoB/jUrhzz7NtP1UXZAU4neMa8cLrKM
	 yWbZZpR0iBwsoBK0NoH3Gwoo3CW0mc51IoVDTZTEZOgClQHIlj1Ymvn/MopuqmSEVzlxT
	 PK3zeBRJVSS/JPB5SAmAvXgDirRp/xKIS+m9WBJ2DZO2Z2ShiGwYdwsM7iGQoMaCW2x5u
	 l1VyQ6nEfcbup9VZBPAIhPm0VCj8mjBlpPaWBr8aMUO+l7f0woRFqPt1Tef6367wLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jFDn95fV;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A497F606A31C;
	Sun, 29 Nov 2026 14:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A497F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jFDn95fV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961865; bh=imMVS1GGxFqX9mnp8lWzSxawqG2dIbB1jCjCHzktM4E=;
	h=From:Date:Subject:To:Cc;
	b=jFDn95fVpW5qn+LchIQ4ZXAQSbBmD1/Gm7zaWXfkKAsM+T/H8+btiAMmnD5o1Jp+h
	 CIV0pFTxG1xOzYvqAX3XcrHvfEyvrsnvcW5vWVU5HUGKrv5uKJOJDD58ivKeycNunN
	 cyA33+32KV5vd7dgycFxiWZwZ3W7fPzqJpnpc6ek=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961803t6dgaddyu
Message-ID: <tencent_E3561AD45714CD407AEA6E39D1013AFDEA0A@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Ju3wMHpsFSVsofmGtMUd+B+vY3cmT2WuQqJ55b0rSfq7JBp/1UvU
	 MVwvfY4wA+WOQwooIvPRVvzDfk9RnFpRkwa7n1v+mZFpXdtaCWr+6lmxg0gAQC3wPNCJ+BMy6H+W
	 PvIaheHr7WPKO8TP81BFjbD1Z1cShqU/4UvWc4HNXwC1+6V35QlZTCKBt3rGKHNzQTlN2vNiWiEN
	 jOFl6EQKl+zq9FxmUAH55XP/wVWI6c3pCl3RXIFLQO+VxCKTbDkRMtyR6q/ZLzg5cLlyMS/8yhi/
	 F85L7DfZS9E8AzJyaU9VAexuJXUPSo+gpyZ4kNPIbDq3joSNfAEIfwkwWe56u6ip+MaWzR4GUOdh
	 t+XSvtjEgnp4RiczxWposbyFt5Bia8zYBHdUmlQ/vS2GJ3OZ2FtYVhE8eeMDRsPdThli1sf6QX4i
	 dr01la4iDVHfJKTN/BtObzzaJgGBxQvu5GS1MWzEuPNDlBsN1OsKADlyg6RetRPFlkxxd3y76RFH
	 Fl7Pmxxg0W3D4Byp3QhU4yUH8x5A8cJhgUIBf4NMm0f7ixeCyK59bB82BSnoM61+q3gYI3p0AduV
	 wBSqJZBoYgBQu4KPILec4C5qsiR/p8D/IZpan0ul1jp0qHTjKU2NR9p8P34RCLvLmTV27Nd+xi3S
	 ljBap0qrGL0Ecpkl5H2oTavmTb9cGR+N9IFyVEjEy8wVdHlRcnnuQTrHKSWMZuSLP7OtF0I96LQm
	 6OOWt+j178kXbP8/EwChjgaji3YkjpQlIIBAKTQEaij5kZdB/rTAgaDi9m6jV+vqHJOB58ftjKJ7
	 cjVru7DtsGGo4ulxYdNfQYJxKud7O5Y0t0lx31vdftgovgfcb3ZUo7/j0nsRnFbYZoLaYTr9MlUE
	 Ya21vvfJkharII82Cr4G3NsS58tGxv26WY+jS+bZiKUYXSn6y0Ign4QP6qrpWGeCP4N4zB2Dy3/m
	 PHkb/b+sueWY6tbD0ID+yCN6cIJVuvxI8l6vOVekRQ0A3s6K3jFECMYF49aQxXdPSVethYC54UQ/
	 wf21gESO6fo8hnUSkPiztMVECl715NaVbJEfnPHwiGz3VDy9NULaHsK4qBfa/ZUUF3kRGv8w==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:38:06 +0400
Subject: [PATCH 1/2] spi: don't mark the controller suspended if queue stop
 fails
To: Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <a98d03272ed5f075ecf0.1.20261129141643073183@1298662399.qq.com>

spi_controller_suspend() logs and returns spi_stop_queue() failure but
still marks the controller suspended. Device PM does not call resume for
a device whose suspend callback fails, so a caller that checks the error
leaves the controller permanently marked suspended and blocks further
transfers.

Return before setting SPI_CONTROLLER_SUSPENDED when the queue does not
drain successfully.

Fixes: bef4a48f4ef7 ("spi: Fix null dereference on suspend")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/spi/spi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index f57f8d5c04345..747acf2d56847 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -3975,12 +3975,14 @@ int spi_controller_suspend(struct spi_controller *ctlr)
 	/* Basically no-ops for non-queued controllers */
 	if (ctlr->queued) {
 		ret = spi_stop_queue(ctlr);
-		if (ret)
+		if (ret) {
 			dev_err(&ctlr->dev, "queue stop failed\n");
+			return ret;
+		}
 	}
 
 	__spi_mark_suspended(ctlr);
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(spi_controller_suspend);
 
-- 
2.34.1

