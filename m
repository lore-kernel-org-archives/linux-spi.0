Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837098;
	b=lRSk/wvvsF/1krQFILYoqS1ZDbjO415l1oqgyw/wpM3DNua/uCxZkMzY4jrtHXMtXYQF
	 o6BeXpmn7RoDrHJhznj1epZfFiE2QtnpJnvtIelG5vpRZJQcxNffiAyLWWZqgA6jeMP46
	 1Tguq16MNrqBgbLNrJsVkUsUhkXwGLgYR+pxIQSruYk891EQXTJqnxask9M14iP7jw/ca
	 l2F+ZWr5dIiv7FvwaBLX81L5/B2toK0jaSagmGo7TRmzxTFzkU3NnMACF3MwaxLOuo6Kj
	 1Wagxmxfd2vfZPWwCqWcbJvv36MPhCC2TSmpQkt03vePQAeZuyFloY0dn5354yGxL+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837098;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=IDSd0ptz+XsMErsZxPEYzQdOH8P3JwDQrKnnGfxpKcg=;
	b=SgnjgUPRpr6v3XUJqRF3i5o2WGt+WyFVxuunjc/yFMS1k2gL+JuLMT/mq4YRNVrrgLVc
	 T962+AzWq2HSX/tLuzz4RINppR/++BLbyUxnGgk4bWCWuFPSMSlvfuNwKiYz73wqZCF3i
	 W7mGTsIegUH0hKh43U+uxmmVmpZrGHnZI77HwhiGScWFRnVIjkahg+rvHYiEnFoYym/U4
	 xOO2zaMD0LyJH5JnMweGULICMkVhze+NfIDzdPw9mMqHfIbf0BOiL4ZWcS5MlEHzhtrFw
	 JNomeHxPU8Ph8tKTbq9/Z8RXbppz2fokR3w+GHgTKqi1u98DZ88kTikDk2Dx9zRhhsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BLj5T5ud;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE84606A335
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE84606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BLj5T5ud
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 86C6B4E4191F;
	Wed,  9 Dec 2026 17:24:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5B352601DE;
	Wed,  9 Dec 2026 17:24:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9542A11ED1FF0;
	Wed, 09 Dec 2026 18:24:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837091; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=IDSd0ptz+XsMErsZxPEYzQdOH8P3JwDQrKnnGfxpKcg=;
	b=BLj5T5udzYPrLxBNZFEQZTeCitQsRw+Moqz1+QZ2vYvVllEmXbqclyUaLJEAmpLPVZRsNI
	oSmFD01R9rOZmzXhH75+O9Qt7dR70j2lChszc9VF267WJWDcjUZ8ovOxJhxlgNuae2Z5xB
	Gub87Jb9BjWynelwy1PEBjIEjdwjX8SA06fXlIj515lIVHgxYSK1dHpFKy8zOtBKUZx/8A
	v6A008K9VTaajLsD62ywdN8HF1mFnbUqT9NpSgaceyuWhRtaWdE4NPjFkLjaMDNZZeygG7
	gnTzZmzoaV5xK3JOfsncAU8Sg6dsrRIHtnMLj5TmKb6i50fyfZsdeVKYQ/sL8A==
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
	stable@vger.kernel.org,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 2/6] spi: cadence-xspi: Switch back to cdns_xspi_set_interrupts()
Date: Wed,  9 Dec 2026 18:24:22 +0100
Message-ID: <20261209172426.209444-3-paul.cercueil@bootlin.com>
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

This reverts commit fa7279acef67 ("spi: cadence: Add Marvell xSPI
interrupt changes").

The driver was fixed to always reset the IRQ status bits before any
transfer. This means that the only code path that enables interrupts was
already clearing the IRQ status bits, and the function
marvell_xspi_set_interrupts() has now no value vs. the regular
cdns_xspi_set_interrupts().

Fixes: 931e389ded0f ("spi: cadence: Add Marvell xfer operation support")
Cc: stable@vger.kernel.org
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v7: New patch. The Fixes tag may look a bit weird (as it does not point
    to the same commit that's reverted) but that's because we can now
    revert because of patch [1/6].
---
 drivers/spi/spi-cadence-xspi.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index 81fd9d550ef4..8f03e104980f 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -359,7 +359,6 @@ struct cdns_xspi_dev {
 
 	const struct cdns_xspi_driver_data *driver_data;
 	int (*sdma_handler)(struct cdns_xspi_dev *cdns_xspi);
-	void (*set_interrupts_handler)(struct cdns_xspi_dev *cdns_xspi, bool enabled);
 
 	bool xfer_in_progress;
 	int current_xfer_qword;
@@ -595,7 +594,7 @@ static int cdns_xspi_controller_init(struct cdns_xspi_dev *cdns_xspi)
 	ctrl_features = readl(cdns_xspi->iobase + CDNS_XSPI_CTRL_FEATURES_REG);
 	cdns_xspi->hw_num_banks = FIELD_GET(CDNS_XSPI_NUM_BANKS, ctrl_features);
 	cdns_xspi->dma_data_width = (ctrl_features & CDNS_XSPI_DMA_DATA_WIDTH) ? 8 : 4;
-	cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	cdns_xspi_set_interrupts(cdns_xspi, false);
 
 	return 0;
 }
@@ -699,7 +698,7 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, true);
+	cdns_xspi_set_interrupts(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
 	memset(cmd_regs, 0, sizeof(cmd_regs));
@@ -730,18 +729,18 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		wait_for_completion(&cdns_xspi->sdma_complete);
 		if (cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+			cdns_xspi_set_interrupts(cdns_xspi, false);
 			return -EIO;
 		}
 		ret = cdns_xspi->sdma_handler(cdns_xspi);
 		if (ret || cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+			cdns_xspi_set_interrupts(cdns_xspi, false);
 			return ret ?: -EIO;
 		}
 	}
 
 	wait_for_completion(&cdns_xspi->cmd_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	cdns_xspi_set_interrupts(cdns_xspi, false);
 
 	cmd_status = cdns_xspi_check_command_status(cdns_xspi);
 	if (cmd_status)
@@ -1036,23 +1035,6 @@ static bool cdns_mrvl_xspi_setup_clock(struct cdns_xspi_dev *cdns_xspi,
 	return update_clk;
 }
 
-static void marvell_xspi_set_interrupts(struct cdns_xspi_dev *cdns_xspi,
-				     bool enabled)
-{
-	u32 intr_enable;
-	u32 irq_status;
-
-	irq_status = readl(cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
-	writel(irq_status, cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
-
-	intr_enable = readl(cdns_xspi->iobase + CDNS_XSPI_INTR_ENABLE_REG);
-	if (enabled)
-		intr_enable |= CDNS_XSPI_INTR_MASK;
-	else
-		intr_enable &= ~CDNS_XSPI_INTR_MASK;
-	writel(intr_enable, cdns_xspi->iobase + CDNS_XSPI_INTR_ENABLE_REG);
-}
-
 static int marvell_xspi_mem_op_execute(struct spi_mem *mem,
 				    const struct spi_mem_op *op)
 {
@@ -1445,13 +1427,11 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 
 	host->mem_ops = &cadence_xspi_mem_ops;
 	cdns_xspi->sdma_handler = &cdns_xspi_sdma_handle;
-	cdns_xspi->set_interrupts_handler = &cdns_xspi_set_interrupts;
 #ifdef CONFIG_64BIT
 	if (cdns_xspi->driver_data->mrvl_hw_overlay) {
 		host->mem_ops = &marvell_xspi_mem_ops;
 		host->transfer_one_message = cdns_xspi_transfer_one_message_b0;
 		cdns_xspi->sdma_handler = &marvell_xspi_sdma_handle;
-		cdns_xspi->set_interrupts_handler = &marvell_xspi_set_interrupts;
 	}
 #endif
 	host->bus_num = -1;
@@ -1574,7 +1554,7 @@ static int cdns_xspi_resume(struct device *dev)
 	}
 #endif
 
-	cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	cdns_xspi_set_interrupts(cdns_xspi, false);
 
 	return spi_controller_resume(cdns_xspi->host);
 }
-- 
2.47.3

