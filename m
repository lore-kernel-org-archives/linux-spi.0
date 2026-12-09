Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837114;
	b=qKGtLXWc9zkSt8+XTKPDrAF5TknAqtzL8WXr3PpFzBHyREKNgmsDzLgjsgT3BF2qpeDn
	 TUDMq6pQ+plFsEqdHttzfEq4fTMOgcgmHU9dZXtQUZUZZ8A5PPsjldwGwiVh36yspCaHz
	 H5TtgHwJZTkbxhaWBBuBeqBfvdHrq8I2tGCyaB+k8v9bcJbHHpiFC7vKzWNiRcvU8r6ZJ
	 4DPTZE9W7ME4OivMEGuqgUixjIgTsgYJlYONWZ51exyLQydWEPbpV8gYPCOGQggtKS7W9
	 zmLv1RBN4LdWnEW4G4dJtX0QuwzNioPXe3R3UbQ3A25/e4Nq9YjoOf2Aye0JET0F97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837114;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=A6n07T7Hks8hbtBPIDDom/dXOlaEtVXtkH0Q6ikZIvU=;
	b=h8Ip05yCBWb+zOBFd0H4Q3DAPB6HgzzOTpUVYRmDK3Jvk0STXJKE9B7b30+s0rPyS795
	 GChYbuXn6H7JtZhnexRLQ/XCCBZRnGjkCxsXmA9r7sPDkNF3dwLOlRtlSQrivq27I3Vd0
	 8YndzC9cyxHdPOI5/6haKnNYoLZtnZWMl1GUsm8KbAxxlEqlZIx1PH5S8nhpVYAzOGpCy
	 JQ8haWL0R9YcCbVxOKmp7sMnOrs4NAxBOd/s5zrrnZnn17sICGyonB5+Wwrub3Wmw2fTd
	 eZMVtEr//EYyELg0kUJaj/KRXZ4CSRSMHqZOiXJiQoGvynlMFbe1tzRf2IaagYhCmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bIVd8VTz;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632DD606A339
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bIVd8VTz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 24AC61A13F3;
	Wed,  9 Dec 2026 17:25:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E5DFA601DE;
	Wed,  9 Dec 2026 17:25:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DD4411ED1FF1;
	Wed, 09 Dec 2026 18:25:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837110; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=A6n07T7Hks8hbtBPIDDom/dXOlaEtVXtkH0Q6ikZIvU=;
	b=bIVd8VTzxA1fYGzy1KoThJ/uD8B0ng55NX0UEOe0MXCP5mnCXtgvLQ2NApDKEoFvaEeTjP
	c+OJWeZjfTz1rBUZWwCCtQ/VnLiXw8AIOOBP6a7lwp4TderllJ7+/pb/SqgJ9RCS+cSJm7
	zzcb9QksmkY+aV89PDALVRG1mOOX7CN1sZuSIIyUvuGJkut9eSMEVNFSANwXWkNGtFyg62
	ibxnTDaHbj3opdAhIdh0R5pwn7MgclNf2pn5wZgqpmAysjowSXIk25CJDmCeDPTymM6uO1
	JGGXm2+Jet7O4SyljGMROHP6X/Pgt9zTVXdYQf6KBrO4IftalG6PT6yZ8bzkAg==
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
Subject: [PATCH v7 6/6] spi: cadence-xspi: Add support for panic writes
Date: Wed,  9 Dec 2026 18:24:26 +0100
Message-ID: <20261209172426.209444-7-paul.cercueil@bootlin.com>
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

Advertise support for panic writes. When a memory op is received with
the 'panic' flag set, the driver will then work without relying on
interrupts and without sleeping.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v7: Adapt to the previous patches, because of the change made to
    the cdns_xspi_set_interrupts() calls

v6: Move check on SDMA transfer length outside the 'use_dma' branch
    in cdns_xspi_sdma_handle()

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
 drivers/spi/spi-cadence-xspi.c | 80 ++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 37 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index b50792acfe8e..056b292dee62 100644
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
 
 	bool xfer_in_progress;
 	int current_xfer_qword;
@@ -483,16 +487,14 @@ static int cdns_xspi_dma_transfer(struct cdns_xspi_dev *cdns_xspi,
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
 
 static u32 cdns_xspi_clear_irq_status(struct cdns_xspi_dev *cdns_xspi)
@@ -505,11 +507,11 @@ static u32 cdns_xspi_clear_irq_status(struct cdns_xspi_dev *cdns_xspi)
 	return irq_status;
 }
 
-static int cdns_xspi_set_stig_mode(struct cdns_xspi_dev *cdns_xspi)
+static int cdns_xspi_set_stig_mode(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
 	int ret;
 
-	ret = cdns_xspi_wait_for_controller_idle(cdns_xspi);
+	ret = cdns_xspi_wait_for_controller_idle(cdns_xspi, sleep);
 	if (ret < 0)
 		return -EIO;
 
@@ -650,7 +652,7 @@ static inline void cdns_xspi_sdma_write(struct cdns_xspi_dev *cdns_xspi, size_t
 	iowrite8_rep(dst, (const u8 *)buf + offset, len);
 }
 
-static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
+static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi, bool use_dma)
 {
 	u32 sdma_size, sdma_trd_info;
 	u8 sdma_dir;
@@ -666,10 +668,13 @@ static int cdns_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
 			sdma_size, cdns_xspi->sdma_xfer_len);
 		return -EINVAL;
 	}
-	ret = cdns_xspi_dma_transfer(cdns_xspi, sdma_size,
-				     sdma_dir == CDNS_XSPI_SDMA_DIR_READ);
-	if (ret != -EAGAIN)
-		return ret;
+
+	if (use_dma) {
+		ret = cdns_xspi_dma_transfer(cdns_xspi, sdma_size,
+					     sdma_dir == CDNS_XSPI_SDMA_DIR_READ);
+		if (ret != -EAGAIN)
+			return ret;
+	}
 
 	switch (sdma_dir) {
 	case CDNS_XSPI_SDMA_DIR_READ:
@@ -693,7 +698,7 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 	int ret;
 	int dummybytes = op->dummy.nbytes;
 
-	ret = cdns_xspi_set_stig_mode(cdns_xspi);
+	ret = cdns_xspi_set_stig_mode(cdns_xspi, !op->panic_write);
 	if (ret)
 		return ret;
 
@@ -701,7 +706,7 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	if (cdns_xspi->irq >= 0)
+	if (cdns_xspi->irq >= 0 && !op->panic_write)
 		cdns_xspi_set_interrupts(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
@@ -731,16 +736,16 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 
-		if (cdns_xspi->irq >= 0) {
+		if (cdns_xspi->irq >= 0 && !op->panic_write) {
 			wait_for_completion(&cdns_xspi->sdma_complete);
 			if (cdns_xspi->sdma_error) {
 				cdns_xspi_set_interrupts(cdns_xspi, false);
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
 				cdns_xspi_set_interrupts(cdns_xspi, false);
@@ -748,10 +753,10 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 		}
 	}
 
-	if (cdns_xspi->irq >= 0) {
+	if (cdns_xspi->irq >= 0 && !op->panic_write) {
 		wait_for_completion(&cdns_xspi->cmd_complete);
 		cdns_xspi_set_interrupts(cdns_xspi, false);
-	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, true)) {
+	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, !op->panic_write)) {
 		return -EIO;
 	}
 
@@ -1106,7 +1111,7 @@ static void m_iowriteq(void __iomem *addr, const void *buf, int len)
 	}
 }
 
-static int marvell_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
+static int marvell_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi, bool use_dma)
 {
 	u32 sdma_size, sdma_trd_info;
 	u8 sdma_dir;
@@ -1221,24 +1226,20 @@ static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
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
 
@@ -1268,7 +1269,7 @@ static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 	int cs_change = 0;
 	int ret;
 
-	ret = cdns_xspi_set_stig_mode(cdns_xspi);
+	ret = cdns_xspi_set_stig_mode(cdns_xspi, true);
 	if (ret)
 		goto out;
 
@@ -1324,7 +1325,7 @@ static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 				cdns_xspi->sdma_xfer_len = current_transfer_len - 1;
 				if (!cdns_xspi_is_sdma_ready(cdns_xspi, true))
 					goto out;
-				if (cdns_xspi->sdma_handler(cdns_xspi))
+				if (cdns_xspi->sdma_handler(cdns_xspi, true))
 					goto out;
 				if (!cdns_xspi_is_stig_ready(cdns_xspi, true))
 					goto out;
@@ -1408,6 +1409,10 @@ static inline bool cdns_is_marvell(struct device *dev)
 	return strstarts(compatible, "marvell,");
 }
 
+static const struct spi_controller_mem_caps cdns_xspi_mem_caps = {
+	.panic_write = true,
+};
+
 static int cdns_xspi_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1541,6 +1546,7 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 	}
 
 	host->num_chipselect = 1 << cdns_xspi->hw_num_banks;
+	host->mem_caps = &cdns_xspi_mem_caps;
 
 	ret = devm_spi_register_controller(dev, host);
 	if (ret) {
-- 
2.47.3

