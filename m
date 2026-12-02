Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217754;
	b=NMHEZzRnJ4orHhQHAZSaRvJru0H9bSqJqy7W+Tumi5FaiYiYaC2b/a4X57viNR5Uf9PB
	 DdjRwvbkl4q+alinP5/AOo8YMeAm4mRk9KrB6uoIJNAVzhs4vUeFh44CeaHfQZ9eNJmsh
	 rnU5kCALk9s28XY85ZDOlq+JJRYn280z9r82nLcHkxo0SiNfj81atpHenBHfltM5eVBLp
	 YgScXcizk+PulIgg6n89u3bbKjVPIBZxZH5xx5JcZC2jsSkPg/uAlWSNSzbYb3kMNhhF+
	 qN+3Z1+TCnFC0jR7rZ8kMJKc/TVhoTQFbsotrOXG12dIofhmHD0u6O+YPN5r3UTXnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217754;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xUJqb171VN8JVsbWHu1BDT3ac622ZI9OxKAEgKgbn3o=;
	b=R3ud454v0aj4C/n+6vCvcgIZ02CktzoZ/7qQ5R0lgqiarp2MMu2OVoSt5LsO/sxgNJwU
	 GaOIG/XkzrmvNj6abHBDMaDmspoWvrd450Rik+7f2N5IYR4ztsExL049VxbgEoz3rNNlw
	 ImHQRHpT0GJjb97O36ur/xROxlrppZLiX5ntbgN2HBlSlayiOKp2AA3achQuNj6G9v+Pj
	 F63TveMaX9LMVVz5Li6I4VRlBG7tXsd62lSx6JCJqd+lU6B/9UlaBPctk6eOxGYwgkaV3
	 5fJ5MZiLUuLYxdp3rODamAindOGDOATOfWvBNZNP8l/Roj0i9tUWOUBsOHbEhp5adAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a8t5f4ul;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A582606A31A
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 13:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A582606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a8t5f4ul
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CBAE51A18E1;
	Wed,  2 Dec 2026 13:22:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9AC246075F;
	Wed,  2 Dec 2026 13:22:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D4E8611EA1915;
	Wed, 02 Dec 2026 14:22:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217747; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=xUJqb171VN8JVsbWHu1BDT3ac622ZI9OxKAEgKgbn3o=;
	b=a8t5f4ultpaL1sixr8jkZWBjC2ECMQteIHt2BRmh2WuMfBXyZPtKH1t9GMdbvZZr3va8W4
	Hzzq3MIgsYTrsgYXC7wccT0hNUYD3ojjdhaz2h8CrVclLIjyW44MuH2vNqan/fLFWONaYK
	EwBcpnYfPuoEejmJgrAolzsgxf6sBZ2cQ/ko+g2l+DWRrdFTPlU2NyrtMiss5x0HLwfNy4
	JTJwDAOrHTQ1mAlIKbUCQV3SJYrV0GRMnYPjeZE084i7WfYVpMiKovW4gX08djTC0RM+fl
	Dpzm/1r+wobiHzvkQEvRZmrsqa+MlHDRIssRO2ZlEelrfhQ9QwYaeQQiJdiDcg==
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
Subject: [PATCH v5 3/4] spi: cadence-xspi: Add support for panic writes
Date: Wed,  2 Dec 2026 14:21:34 +0100
Message-ID: <20261202132135.470814-4-paul.cercueil@bootlin.com>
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

Advertise support for panic writes. When a memory op is received with
the 'panic' flag set, the driver will then work without relying on
interrupts and without sleeping.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v5: Update the new cdns_xspi_sdma_handle() introduced by a third-party
    since the v4, so that it will work with panic writes.

v3-v4: No change

v2: - Don't enable interrupts if doing a panic write
    - Use a new cdns_readl_poll() macro that will resolve to calling
      readl_relaxed_poll_timeout_atomic() when doing a panic write, or
      readl_relaxed_poll_timeout() otherwise.
    - Drop cdns_xspi->panic_write. We don't actually need to check it in
      cdns_xspi_is_dll_locked(), because this code is never called in
      the kernel panic path.
---
 drivers/spi/spi-cadence-xspi.c | 89 ++++++++++++++++++----------------
 1 file changed, 47 insertions(+), 42 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index 4a5376e495c6..55886eb5f34a 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -295,6 +295,10 @@
 #define GENERIC_CMD_REG_3_NEEDED(len)		(len > 7)
 #define GENERIC_CMD_REG_2_NEEDED(len)		(len > 3)
 
+#define cdns_readl_poll(addr, val, cond, delay_us, timeout_us, can_sleep) \
+	((can_sleep) ? readl_relaxed_poll_timeout(addr, val, cond, delay_us, timeout_us) \
+		     : readl_relaxed_poll_timeout_atomic(addr, val, cond, delay_us, timeout_us))
+
 enum cdns_xspi_stig_instr_type {
 	CDNS_XSPI_STIG_INSTR_TYPE_0,
 	CDNS_XSPI_STIG_INSTR_TYPE_1,
@@ -358,7 +362,7 @@ struct cdns_xspi_dev {
 	u8 hw_num_banks;
 
 	const struct cdns_xspi_driver_data *driver_data;
-	int (*sdma_handler)(struct cdns_xspi_dev *cdns_xspi);
+	int (*sdma_handler)(struct cdns_xspi_dev *cdns_xspi, bool use_dma);
 	void (*set_interrupts_handler)(struct cdns_xspi_dev *cdns_xspi, bool enabled);
 
 	bool xfer_in_progress;
@@ -484,23 +488,21 @@ static int cdns_xspi_dma_transfer(struct cdns_xspi_dev *cdns_xspi,
 	return ret;
 }
 
-static int cdns_xspi_wait_for_controller_idle(struct cdns_xspi_dev *cdns_xspi)
+static int cdns_xspi_wait_for_controller_idle(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
 	u32 ctrl_stat;
 
-	return readl_relaxed_poll_timeout(cdns_xspi->iobase +
-					  CDNS_XSPI_CTRL_STATUS_REG,
-					  ctrl_stat,
-					  ((ctrl_stat &
-					    CDNS_XSPI_CTRL_BUSY) == 0),
-					  100, 1000);
+	return cdns_readl_poll(cdns_xspi->iobase + CDNS_XSPI_CTRL_STATUS_REG,
+			       ctrl_stat, !(ctrl_stat & CDNS_XSPI_CTRL_BUSY),
+			       100, 1000, sleep);
+
 }
 
-static int cdns_xspi_set_stig_mode(struct cdns_xspi_dev *cdns_xspi)
+static int cdns_xspi_set_stig_mode(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
 	int ret;
 
-	ret = cdns_xspi_wait_for_controller_idle(cdns_xspi);
+	ret = cdns_xspi_wait_for_controller_idle(cdns_xspi, sleep);
 	if (ret < 0)
 		return -EIO;
 
@@ -641,7 +643,7 @@ static inline void cdns_xspi_sdma_write(struct cdns_xspi_dev *cdns_xspi, size_t
 	iowrite8_rep(dst, (const u8 *)buf + offset, len);
 }
 
-static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
+static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi, bool use_dma)
 {
 	u32 sdma_size, sdma_trd_info;
 	u8 sdma_dir;
@@ -651,16 +653,18 @@ static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
 	sdma_trd_info = readl(cdns_xspi->iobase + CDNS_XSPI_SDMA_TRD_INFO_REG);
 	sdma_dir = FIELD_GET(CDNS_XSPI_SDMA_DIR, sdma_trd_info);
 
-	if (sdma_size > cdns_xspi->sdma_xfer_len) {
-		dev_err(cdns_xspi->dev,
-			"SDMA size %u exceeds the requested length %u\n",
-			sdma_size, cdns_xspi->sdma_xfer_len);
-		return -EINVAL;
+	if (use_dma) {
+		if (sdma_size > cdns_xspi->sdma_xfer_len) {
+			dev_err(cdns_xspi->dev,
+				"SDMA size %u exceeds the requested length %u\n",
+				sdma_size, cdns_xspi->sdma_xfer_len);
+			return -EINVAL;
+		}
+		ret = cdns_xspi_dma_transfer(cdns_xspi, sdma_size,
+					     sdma_dir == CDNS_XSPI_SDMA_DIR_READ);
+		if (ret != -EAGAIN)
+			return ret;
 	}
-	ret = cdns_xspi_dma_transfer(cdns_xspi, sdma_size,
-				     sdma_dir == CDNS_XSPI_SDMA_DIR_READ);
-	if (ret != -EAGAIN)
-		return ret;
 
 	switch (sdma_dir) {
 	case CDNS_XSPI_SDMA_DIR_READ:
@@ -684,13 +688,13 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 	int ret;
 	int dummybytes = op->dummy.nbytes;
 
-	ret = cdns_xspi_set_stig_mode(cdns_xspi);
+	ret = cdns_xspi_set_stig_mode(cdns_xspi, !op->panic_write);
 	if (ret)
 		return ret;
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	if (cdns_xspi->irq >= 0)
+	if (cdns_xspi->irq >= 0 && !op->panic_write)
 		cdns_xspi->set_interrupts_handler(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
@@ -720,16 +724,16 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 
-		if (cdns_xspi->irq >= 0) {
+		if (cdns_xspi->irq >= 0 && !op->panic_write) {
 			wait_for_completion(&cdns_xspi->sdma_complete);
 			if (cdns_xspi->sdma_error) {
 				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
 				return -EIO;
 			}
-		} else if (!cdns_xspi_is_sdma_ready(cdns_xspi, true)) {
+		} else if (!cdns_xspi_is_sdma_ready(cdns_xspi, !op->panic_write)) {
 			return -EIO;
 		}
-		ret = cdns_xspi->sdma_handler(cdns_xspi);
+		ret = cdns_xspi->sdma_handler(cdns_xspi, !op->panic_write);
 		if (ret || cdns_xspi->sdma_error) {
 			if (cdns_xspi->irq >= 0)
 				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
@@ -737,10 +741,10 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 		}
 	}
 
-	if (cdns_xspi->irq >= 0) {
+	if (cdns_xspi->irq >= 0 && !op->panic_write) {
 		wait_for_completion(&cdns_xspi->cmd_complete);
 		cdns_xspi->set_interrupts_handler(cdns_xspi, false);
-	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, true)) {
+	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, !op->panic_write)) {
 		return -EIO;
 	}
 
@@ -1119,7 +1123,7 @@ static void m_iowriteq(void __iomem *addr, const void *buf, int len)
 	}
 }
 
-static int marvell_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
+static int marvell_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi, bool use_dma)
 {
 	u32 sdma_size, sdma_trd_info;
 	u8 sdma_dir;
@@ -1235,24 +1239,20 @@ static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
 	u32 ctrl_stat;
 
-	return !readl_relaxed_poll_timeout
-		(cdns_xspi->iobase + CDNS_XSPI_CTRL_STATUS_REG,
-		ctrl_stat,
-		((ctrl_stat & BIT(3)) == 0),
-		sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
-		sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0);
+	return !cdns_readl_poll(cdns_xspi->iobase + CDNS_XSPI_CTRL_STATUS_REG,
+				ctrl_stat, !(ctrl_stat & BIT(3)),
+				MRVL_XSPI_POLL_DELAY_US,
+				MRVL_XSPI_POLL_TIMEOUT_US, sleep);
 }
 
 static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
 	u32 ctrl_stat;
 
-	if (readl_relaxed_poll_timeout
-	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
-	     ctrl_stat,
-	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
-	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
-	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
+	if (cdns_readl_poll(cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG, ctrl_stat,
+			    ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
+			    MRVL_XSPI_POLL_DELAY_US, MRVL_XSPI_POLL_TIMEOUT_US,
+			    sleep)) {
 		return false;
 	}
 
@@ -1282,7 +1282,7 @@ static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 	int cs_change = 0;
 	int ret;
 
-	ret = cdns_xspi_set_stig_mode(cdns_xspi);
+	ret = cdns_xspi_set_stig_mode(cdns_xspi, true);
 	if (ret)
 		goto out;
 
@@ -1337,7 +1337,7 @@ static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 				cdns_xspi->sdma_xfer_len = current_transfer_len - 1;
 				if (!cdns_xspi_is_sdma_ready(cdns_xspi, true))
 					goto out;
-				if (cdns_xspi->sdma_handler(cdns_xspi))
+				if (cdns_xspi->sdma_handler(cdns_xspi, true))
 					goto out;
 				if (!cdns_xspi_is_stig_ready(cdns_xspi, true))
 					goto out;
@@ -1417,6 +1417,10 @@ static inline bool cdns_is_marvell(struct device *dev)
 	return strstarts(compatible, "marvell,");
 }
 
+static const struct spi_controller_mem_caps cdns_xspi_mem_caps = {
+	.panic_write = true,
+};
+
 static int cdns_xspi_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1550,6 +1554,7 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 	}
 
 	host->num_chipselect = 1 << cdns_xspi->hw_num_banks;
+	host->mem_caps = &cdns_xspi_mem_caps;
 
 	ret = devm_spi_register_controller(dev, host);
 	if (ret) {
-- 
2.47.3

