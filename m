Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837110;
	b=CiP7nFSFVBOX3dg/OLh0C5KrVmbCG/p49IU35orE5BRKsySFKPanYosMI4ZKxN2FPSTV
	 ZgUDntkAEmCk/GQ4bS2cdWB7CqCiSqBBACwXKXSx0Dv8jkkHvXJH0Bx/ZXhgQVTqsC7Ha
	 3xn10eV0A4G0yU18P3mnQNJPXRFG0mqtoQrnWdg9+MlJSMcg5v6opXRhHLeUMtxyMnh+V
	 NVMipEKJWa2naA1dG6wSoinQtYfcfM96ARovjnXLIF7AU/AesKR38AGXilxkoeIwiIR6F
	 tWxMt04ymX6CgpBiKN/85HwiZprM4WXQgccQ+mg4AwIDf8rJZtDi6vslaHm6y2MJ/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837110;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=R3EhAy45UpCEdwV1qDJKgK44xnVz6kY0jvY0v3F26+A=;
	b=svMg0E229LJjRz7TzTIyiD+Er6c2YX1EGc0GYsjDhvhCU5h9aLWDsFBX7dnDV+tIbt6i
	 szUWfUlumz7i7jR+Gu9x/QpfHjkZIGcLUdPYSR3GDT3JNtixxL8N6uFMAS1k0GD/2qlV2
	 YJYXihc5tE3RUe7ZXqr57DrmDu1i7Lx1JSNIX9C8OykuMaQTpu1XReqVerxPX+pBO6lQI
	 UZCSe5mEg2O6aEQBkYMLzFrwxOdERy/rDQQJAWHssxZm9uWXgz0Ss9IvzXFK5R599jS7J
	 4Ckg7nwqajPjvmPKKwWtwvvBYW+x/Mpyy8FkO/UdSjjZE8JCPdnv0q3mcazm5ZNRExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iaKXbtUt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6760C606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6760C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iaKXbtUt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 141F01A13F3;
	Wed,  9 Dec 2026 17:25:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DD163601DE;
	Wed,  9 Dec 2026 17:25:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 39C7411ED1FF5;
	Wed, 09 Dec 2026 18:25:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837108; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=R3EhAy45UpCEdwV1qDJKgK44xnVz6kY0jvY0v3F26+A=;
	b=iaKXbtUtsOT9ArTrdylPUeKJKALWM4RsGRQX624nGJSRUfxH9lCkSCdkOk+9kiKJt3rTNZ
	iz1S27iH4uLo455siD0rsh7Cz+lwuytufWW3cymd0kvyk5sFJYdtqRK8RA8h5P7+pMioHH
	MBv4TyrTw1f5H3LTn+B87Cn2s6GHjbSO+MoEn82hoeBGBfLnqyo7rHE3ZbZsKOJo+IoKSC
	LjbSJuOobp6/bIcJza4HXaqwOerMM73mFzPzn7QlkZqiMe2v2draqFY2LrEQowyn7cayHF
	Wb+MjoI3Dp/AysGsTk7JTJqJw1crZyum6qWgeARZ5rgaNoBIOZ5dlglxCpmSJA==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Witold Sadowski <wsadowski@marvell.com>,
	linux-spi@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 5/6] spi: cadence-xspi: Add irq-less support
Date: Wed,  9 Dec 2026 18:24:25 +0100
Message-ID: <20261209172426.209444-6-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209172426.209444-1-paul.cercueil@bootlin.com>
References: <20261209172426.209444-1-paul.cercueil@bootlin.com>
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

v7: Adapt to the previous patches, because of the change made to
    the cdns_xspi_set_interrupts() calls

v6: No change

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
index ca7e190f4574..b50792acfe8e 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -277,7 +277,7 @@
 #define MRVL_XFER_QWORD_BYTECOUNT	 8
 #define MRVL_XFER_MAX_LEN (MRVL_XFER_QWORD_COUNT * MRVL_XFER_QWORD_BYTECOUNT)
 
-#define MRVL_XSPI_POLL_TIMEOUT_US	1000
+#define MRVL_XSPI_POLL_TIMEOUT_US	100000
 #define MRVL_XSPI_POLL_DELAY_US		10
 
 /* Macros for calculating data bits in generic command
@@ -364,6 +364,9 @@ struct cdns_xspi_dev {
 	int current_xfer_qword;
 };
 
+static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+
 static void cdns_xspi_dma_cleanup(void *data)
 {
 	struct cdns_xspi_dev *cdns_xspi = data;
@@ -698,7 +701,8 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	cdns_xspi_set_interrupts(cdns_xspi, true);
+	if (cdns_xspi->irq >= 0)
+		cdns_xspi_set_interrupts(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
 	memset(cmd_regs, 0, sizeof(cmd_regs));
@@ -727,20 +731,29 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 
-		wait_for_completion(&cdns_xspi->sdma_complete);
-		if (cdns_xspi->sdma_error) {
-			cdns_xspi_set_interrupts(cdns_xspi, false);
+		if (cdns_xspi->irq >= 0) {
+			wait_for_completion(&cdns_xspi->sdma_complete);
+			if (cdns_xspi->sdma_error) {
+				cdns_xspi_set_interrupts(cdns_xspi, false);
+				return -EIO;
+			}
+		} else if (!cdns_xspi_is_sdma_ready(cdns_xspi, true)) {
 			return -EIO;
 		}
 		ret = cdns_xspi->sdma_handler(cdns_xspi);
 		if (ret || cdns_xspi->sdma_error) {
-			cdns_xspi_set_interrupts(cdns_xspi, false);
+			if (cdns_xspi->irq >= 0)
+				cdns_xspi_set_interrupts(cdns_xspi, false);
 			return ret ?: -EIO;
 		}
 	}
 
-	wait_for_completion(&cdns_xspi->cmd_complete);
-	cdns_xspi_set_interrupts(cdns_xspi, false);
+	if (cdns_xspi->irq >= 0) {
+		wait_for_completion(&cdns_xspi->cmd_complete);
+		cdns_xspi_set_interrupts(cdns_xspi, false);
+	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, true)) {
+		return -EIO;
+	}
 
 	cmd_status = cdns_xspi_check_command_status(cdns_xspi);
 	if (cmd_status)
@@ -1202,6 +1215,7 @@ static int cdns_xspi_prepare_transfer(int cs, int dir, int len, u32 *cmd_regs)
 
 	return 0;
 }
+#endif /* CONFIG_64BIT */
 
 static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
@@ -1240,6 +1254,7 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	return true;
 }
 
+#ifdef CONFIG_64BIT
 static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 					   struct spi_message *m)
 {
@@ -1497,15 +1512,17 @@ static int cdns_xspi_probe(struct platform_device *pdev)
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

