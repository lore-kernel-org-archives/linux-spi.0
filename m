Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217747;
	b=L5j6h+7bDtaswMz3Y9mbXGDqi817YPYwaLBWJCecmfmb9h3kyK27apFMfsfdspKtUT4+
	 1ZC6V01AbgsTyyR4q1jqLHA88U0CNbsMXdR86zEQ67bNetRka936sfAihIn0hswKQvrZJ
	 EvXCWHmBKo2md0SbuzleVTzskxPYvf5x76FrRqBAfV3m2jJcRUNpHDXbZA78/G/ljVJbc
	 s/TylmTo+j6XGu/zuTmOQvO0WxJqNkjvamCR1KOZ2SW2HbvIFAiwFeupfniNcyB9ObGZ2
	 pbtLtdSmjcr4TsuyRLFDnelQnl/2ezUdLKIYZylNrdm9AEzbCh9JKPujeR1AK1ts8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217747;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=wTFCOITPZOwJ5mwoYpRQrMoB7uCYlIiYWlhNuSFAOJk=;
	b=B3A3ck5OAcDIr+Dz9lNZCNIo20dGwwDAgfOI9V5Puv+EYo48rz0DDM0U9VsP0E5YvHDD
	 fDpUrYX0yJouV2N4ihPEwtonnWQE9fqH7phn0cb64GziLMGiLdaFNQnxYzi5cel2QMUvD
	 apOb9yy+8oF3zVtYellmCNdVIBkw1xiVYw+wwoZrM1aNYG26x226i3N4WWYvwCX1l3lSa
	 2IJprMpY+vmTE9aHKYvR1aVCP773ZkglQRbho3YtcxFRrQ7T18t0ax+o35oRGG7nNK6ZO
	 0xiSLf7iYIMY/aezHtmkPoUKpXC3OihRuVETDqCDg471Sof8fVfzl6VYocsNa2c7z2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=smdaxd5e;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ACB606A32D
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 13:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96ACB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=smdaxd5e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4164DC2AC48;
	Wed,  2 Dec 2026 13:22:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 489376075F;
	Wed,  2 Dec 2026 13:22:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22CF211EA190F;
	Wed, 02 Dec 2026 14:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217740; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=wTFCOITPZOwJ5mwoYpRQrMoB7uCYlIiYWlhNuSFAOJk=;
	b=smdaxd5eBHpkPh26Ug5cWv5jMHV0luM6e8WvDkKKCuoJWcUEsUvJbHVbL8cvHYezKQDugj
	OD/8v0ePciGJwQNW8JMOmOW+XahVp0Yapa1HdYDFqhkkNKWa5/51aKnkTMh8renBdf1NSJ
	RxwHUKgBsjR6GFIvpsiTypSIdKD0AuyxDa043IJUdX0TRi9j0mgpZ8Wv9H22ufIXdomWxH
	pDJtucV+xMgxHDbQORIp9ZdSqpONXMGz56uqUub4Cs0ZS7JsPE/aIkIV14C9qBzTG4rRzm
	8HLAv4yLsxMu0c34NZZ+eTnjdcCM3EQuD+XcgTmVDEG/+gjfwM+5nCFwBgz1BA==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v5 2/4] spi: cadence-xspi: Add irq-less support
Date: Wed,  2 Dec 2026 14:21:33 +0100
Message-ID: <20261202132135.470814-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202132135.470814-1-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

Make the interrupt line optional. If not provided, the driver will
instead resort to polling registers.

This can be useful in itself, but will be used later to support write on
kernel panic.

Note that in irq-less mode we use cdns_xspi_is_{sdma,stig}_ready() to
wait for the commands to complete. The old timeout value was way too low
to cover large transfers, so it was increased to 100 ms.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v5:
- Use forward declarations for cdns_xspi_is_{sdma,stig}_ready()
  instead of moving them.
- Increase MRVL_XSPI_POLL_TIMEOUT_US timeout value

v3-v4: No change

v2: Make sure we only enable interrupts if not using polling mode
---
 drivers/spi/spi-cadence-xspi.c | 49 +++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 16 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index f5106df93355..4a5376e495c6 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -277,7 +277,7 @@
 #define MRVL_XFER_QWORD_BYTECOUNT	 8
 #define MRVL_XFER_MAX_LEN (MRVL_XFER_QWORD_COUNT * MRVL_XFER_QWORD_BYTECOUNT)
 
-#define MRVL_XSPI_POLL_TIMEOUT_US	1000
+#define MRVL_XSPI_POLL_TIMEOUT_US	100000
 #define MRVL_XSPI_POLL_DELAY_US		10
 
 /* Macros for calculating data bits in generic command
@@ -365,6 +365,9 @@ struct cdns_xspi_dev {
 	int current_xfer_qword;
 };
 
+static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+
 static void cdns_xspi_dma_cleanup(void *data)
 {
 	struct cdns_xspi_dev *cdns_xspi = data;
@@ -687,7 +690,8 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, true);
+	if (cdns_xspi->irq >= 0)
+		cdns_xspi->set_interrupts_handler(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
 	memset(cmd_regs, 0, sizeof(cmd_regs));
@@ -716,20 +720,29 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 
-		wait_for_completion(&cdns_xspi->sdma_complete);
-		if (cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+		if (cdns_xspi->irq >= 0) {
+			wait_for_completion(&cdns_xspi->sdma_complete);
+			if (cdns_xspi->sdma_error) {
+				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+				return -EIO;
+			}
+		} else if (!cdns_xspi_is_sdma_ready(cdns_xspi, true)) {
 			return -EIO;
 		}
 		ret = cdns_xspi->sdma_handler(cdns_xspi);
 		if (ret || cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+			if (cdns_xspi->irq >= 0)
+				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
 			return ret ?: -EIO;
 		}
 	}
 
-	wait_for_completion(&cdns_xspi->cmd_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	if (cdns_xspi->irq >= 0) {
+		wait_for_completion(&cdns_xspi->cmd_complete);
+		cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, true)) {
+		return -EIO;
+	}
 
 	cmd_status = cdns_xspi_check_command_status(cdns_xspi);
 	if (cmd_status)
@@ -1216,6 +1229,7 @@ static int cdns_xspi_prepare_transfer(int cs, int dir, int len, u32 *cmd_regs)
 
 	return 0;
 }
+#endif /* CONFIG_64BIT */
 
 static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
@@ -1254,6 +1268,7 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	return true;
 }
 
+#ifdef CONFIG_64BIT
 static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 					   struct spi_message *m)
 {
@@ -1506,15 +1521,17 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 	}
 #endif
 
-	cdns_xspi->irq = platform_get_irq(pdev, 0);
-	if (cdns_xspi->irq < 0)
-		return -ENXIO;
+	cdns_xspi->irq = platform_get_irq_optional(pdev, 0);
+	if (cdns_xspi->irq < 0 && cdns_xspi->irq != -ENXIO)
+		return cdns_xspi->irq;
 
-	ret = devm_request_irq(dev, cdns_xspi->irq, cdns_xspi_irq_handler,
-			       IRQF_SHARED, pdev->name, cdns_xspi);
-	if (ret) {
-		dev_err(dev, "Failed to request IRQ: %d\n", cdns_xspi->irq);
-		return ret;
+	if (cdns_xspi->irq >= 0) {
+		ret = devm_request_irq(dev, cdns_xspi->irq, cdns_xspi_irq_handler,
+				       IRQF_SHARED, pdev->name, cdns_xspi);
+		if (ret) {
+			dev_err(dev, "Failed to request IRQ: %d\n", cdns_xspi->irq);
+			return ret;
+		}
 	}
 
 #ifdef CONFIG_64BIT
-- 
2.47.3

