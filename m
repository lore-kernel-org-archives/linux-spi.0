Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721525;
	b=kZzHp5241LNQyF9l/69pdbc9mNOdDPn9TZdZJsVijUixxUCegzxvODGDcnB7ABhcC/Cb
	 RgQ97gpRg76h129cL9D31/9z8u1YFQm2WRzU0tbbs8oww7imS2LFGHBgV9wNw2Wo6Kmff
	 PobYK3/OPZqkKL+eDhkg4rHy32S8sohlfLwg9VDel+We1VNhD6fEZ5+CMSxsmOW0nGmMM
	 TVN9OJ7TDR4HfCRLh1zB8zLWBtdn+aEvkX2opVa1xaTcoMBiR+oOdLSBFyJwqC7mEkSRY
	 quUh7devbMHC22xjrXULqBjqvzwQtwcSesDsXW+34AaOMSUwg6cY1bOb4h0pq2yA3ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kHYKWzurDU8P0U4jLjxWcPNRhmkraTesdiBKyD1oWSo=;
	b=SxuPLS7AejO36d+nnjjjdKusctbzM4LEhMbg+Scu5qucNRlG/QFSKVJTY74gzDZi9h/t
	 XNN4ZW/XazR9Wt37snOQ+mFgpiPgiVkZkGD3ilY9SZXRCiCMp+oT7MIiz/lvJpH60EbuT
	 KGKXxC1Gcv9MHhHdheN6WIXBaXdlvVV9RSglzIz+IVxOJD6AYWhhNf8KSVqjNChcUpeu/
	 EKSvlPX8Lntz//kMfLngMHhjtof3YuM2S+Utaq2SE6MJX3E9equZd88MYtiWfNIKQmncc
	 aU203YX5PbKLlwC2Wezx2rItgOcMIhjV38EJASe3vc5y5zf9HscmFhPjx5jgDelfzNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjsLhxZC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812D7606A334;
	Tue,  8 Dec 2026 09:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjsLhxZC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796721525;
	b=py9rSepAE3TM4vKrG9nf3k9t9ZJNjgvLVFAL+6U+RNdJPLg5W7l0127tdTzmYLLMGHs2
	 mIwCSB292Xf67cC2LCMnaWya9g5b55xTUOX3tZWU6u+DlAVXD8xg2pfgjbTW9hd+jMEZs
	 vuPFb4hCZsTcYED7pF/Lji4T4kwaJD9yQY6k8CIDdzzAEH6j71NmrqDiJ7pCl4eglLH/P
	 +vTTmA/3QzmEEhc7zopZGknNAsoYR/Jl3By0CUo4TLgUwgTLkDn+G93cUEJbwYQHeiV9L
	 skhtMnLvJ0RjjwTcz14uhg9iSX4aGHIp0qU0bM0iC3JW0KXHt9RneXKLZXIh13LV54g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796721525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kHYKWzurDU8P0U4jLjxWcPNRhmkraTesdiBKyD1oWSo=;
	b=wD61LsrmxcYFFcOrbaCvqxcJwmCuBzwmBDXYvPpyLXqmsys7scPVc6Vn6D+06bCE1SK2
	 I9aYQoLazLa+rHzKB37JC/20a2KTfA+CH7fXGjl0aIzpcUwvJMlHnuI+3PRC4i/qD1RPi
	 2S9GzPCYMqw0++YKCk6vPmi7By4gQnPeBXiJ97KpHi8Jf3sSlL1t5fW3jAfQgC4otAsqd
	 iIk5G1hzb6hR0PLfWK2roVwgY61SDrexVsE7nGLEyvA7z+7jZpmxBtrQuheiF46bFdYK0
	 6s8w3CTLC0IQSk1cGiV//gA0ol1ZCgpXCLwXfCx88z9IS6/bNh7bSB03ooBs01Ge3/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCE5B1F00A11;
	Tue,  8 Dec 2026 09:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721525;
	bh=kHYKWzurDU8P0U4jLjxWcPNRhmkraTesdiBKyD1oWSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PjsLhxZCi8CImdJuQNTJJOCORkKOKl3P0LiMGgcMVsBLMH/hvRXyTRAVOXnhT+3Be
	 c02EWKMlMb1CYaBl8+kZVjcgEeuGENLAhzAw7Luqfuzm0/D2tMTWWTkmxsYY3Kj1Mm
	 d2Aa896JmJm45bQoFkxI6U3y6nfW8Rx/1IgfSfKqa60fMrmfogfiGEWBRThdT/1t1k
	 uY88fBJSlPIJIGtp/B7kVK3Ke3XtXOkNsgVTF/12c0ZYee9MGUxbdTb0pdsW9IG+ci
	 sTZ6kyv5vHOVvzHBclDXzDmgbzMXXYl5L0QndYtzOFwuLoKsl7iCYqvv19/sqswomd
	 q2GdzV695ZISg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53B375124D;
	Tue,  8 Dec 2026 09:18:44 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 08 Dec 2026 17:18:26 +0800
Subject: [PATCH 2/2] spi: dw: add Ambarella CV75 quirks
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
Message-Id: <20261208-cv75-spi-v1-2-f445f8090c65@ambarella.com>
References: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
In-Reply-To: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796721522; l=4681;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=lvV3ef7s9kY1hMRhM8381cxsV68vMg88p/oJ0D/0D5w=;
 b=eS5BzqSXN6OXim0gtab+cpGS8olEN6XHxIgQuPQwxzFyo2VzFywp0o8NGL8WK7EmkOIBqO0Nj
 biYb6rgN4KyBbbhIUJP8PRWvGG+L5GZdvX72D3V6gdr52MDa++88Qn3
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
DesignWare licensed block. At the register level it is close enough
to DW APB SSI that a full custom SPI driver is unnecessary: reuse
spi-dw with small platform quirks.

Quirks:
- CTRLR0 bit 17 residue flush
- IMR[10:8] reset-unmasked; write IMR=0 (mask_intr(0xff) is not enough)
- TXFTLR is 7-bit while FIFO depth is 32; hard-code fifo_len

DMA support is left for a later change once an Ambarella DMA engine
is available (0x50/0x54 are not DMATDLR/DMARDLR on this IP).

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/spi/spi-dw-core.c | 20 +++++++++++++++++++-
 drivers/spi/spi-dw-mmio.c | 16 ++++++++++++++++
 drivers/spi/spi-dw.h      |  3 +++
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-dw-core.c b/drivers/spi/spi-dw-core.c
index ad8aad958c76..33de16e23d07 100644
--- a/drivers/spi/spi-dw-core.c
+++ b/drivers/spi/spi-dw-core.c
@@ -229,6 +229,10 @@ static irqreturn_t dw_spi_transfer_handler(struct dw_spi *dws)
 	dw_reader(dws);
 	if (!dws->rx_len) {
 		dw_spi_mask_intr(dws, 0xff);
+		if (dws->caps & DW_SPI_CAP_AMBARELLA_WIDE_IMR) {
+			dw_writel(dws, DW_SPI_IMR, 0);
+			dw_readl(dws, DW_SPI_ICR);
+		}
 		spi_finalize_current_transfer(dws->ctlr);
 	} else if (dws->rx_len <= dw_readl(dws, DW_SPI_RXFTLR)) {
 		dw_writel(dws, DW_SPI_RXFTLR, dws->rx_len - 1);
@@ -254,11 +258,21 @@ static irqreturn_t dw_spi_irq(int irq, void *dev_id)
 	struct dw_spi *dws = spi_controller_get_devdata(ctlr);
 	u16 irq_status = dw_readl(dws, DW_SPI_ISR) & DW_SPI_INT_MASK;
 
-	if (!irq_status)
+	if (!irq_status) {
+		if (dws->caps & DW_SPI_CAP_AMBARELLA_WIDE_IMR) {
+			dw_writel(dws, DW_SPI_IMR, 0);
+			dw_readl(dws, DW_SPI_ICR);
+			return IRQ_HANDLED;
+		}
 		return IRQ_NONE;
+	}
 
 	if (!ctlr->cur_msg) {
 		dw_spi_mask_intr(dws, 0xff);
+		if (dws->caps & DW_SPI_CAP_AMBARELLA_WIDE_IMR) {
+			dw_writel(dws, DW_SPI_IMR, 0);
+			dw_readl(dws, DW_SPI_ICR);
+		}
 		return IRQ_HANDLED;
 	}
 
@@ -286,6 +300,10 @@ static u32 dw_spi_prepare_cr0(struct dw_spi *dws, struct spi_device *spi)
 		/* CTRLR0[11] Shift Register Loop */
 		if (spi->mode & SPI_LOOP)
 			cr0 |= DW_PSSI_CTRLR0_SRL;
+
+		/* CTRLR0[17] Residue flush, Ambarella extension */
+		if (dws->caps & DW_SPI_CAP_AMBARELLA_RESIDUE)
+			cr0 |= DW_AMBARELLA_CTRLR0_RESIDUE;
 	} else {
 		/* CTRLR0[ 7: 6] Frame Format */
 		cr0 |= FIELD_PREP(DW_HSSI_CTRLR0_FRF_MASK, DW_SPI_CTRLR0_FRF_MOTO_SPI);
diff --git a/drivers/spi/spi-dw-mmio.c b/drivers/spi/spi-dw-mmio.c
index 603e81a92c57..c361efc5ee0d 100644
--- a/drivers/spi/spi-dw-mmio.c
+++ b/drivers/spi/spi-dw-mmio.c
@@ -216,6 +216,21 @@ static int dw_spi_pssi_init(struct platform_device *pdev,
 	return 0;
 }
 
+static int dw_spi_cv75_init(struct platform_device *pdev,
+			    struct dw_spi_mmio *dwsmmio)
+{
+	struct dw_spi *dws = &dwsmmio->dws;
+
+	dws->caps |= DW_SPI_CAP_AMBARELLA_RESIDUE |
+		     DW_SPI_CAP_AMBARELLA_WIDE_IMR;
+
+	/* TXFTLR is 7-bit; depth is 32, so the generic probe over-detects. */
+	dws->fifo_len = 32;
+	dw_writel(dws, DW_SPI_IMR, 0);
+
+	return 0;
+}
+
 static int dw_spi_hssi_init(struct platform_device *pdev,
 			    struct dw_spi_mmio *dwsmmio)
 {
@@ -436,6 +451,7 @@ static const struct of_device_id dw_spi_mmio_of_match[] = {
 	{ .compatible = "mscc,ocelot-spi", .data = dw_spi_mscc_ocelot_init},
 	{ .compatible = "mscc,jaguar2-spi", .data = dw_spi_mscc_jaguar2_init},
 	{ .compatible = "amazon,alpine-dw-apb-ssi", .data = dw_spi_alpine_init},
+	{ .compatible = "ambarella,cv75-spi", .data = dw_spi_cv75_init},
 	{ .compatible = "renesas,rzn1-spi", .data = dw_spi_pssi_init},
 	{ .compatible = "snps,dwc-ssi-1.01a", .data = dw_spi_hssi_init},
 	{ .compatible = "snps,dwc-ssi-2.00a", .data = dw_spi_hssi_init},
diff --git a/drivers/spi/spi-dw.h b/drivers/spi/spi-dw.h
index 2f2debc64e73..0b7c1698029d 100644
--- a/drivers/spi/spi-dw.h
+++ b/drivers/spi/spi-dw.h
@@ -32,6 +32,8 @@
 /* DW SPI controller capabilities */
 #define DW_SPI_CAP_CS_OVERRIDE		BIT(0)
 #define DW_SPI_CAP_DFS32		BIT(1)
+#define DW_SPI_CAP_AMBARELLA_RESIDUE	BIT(2)
+#define DW_SPI_CAP_AMBARELLA_WIDE_IMR	BIT(3)
 
 /* Register offsets (Generic for both DWC APB SSI and DWC SSI IP-cores) */
 #define DW_SPI_CTRLR0			0x00
@@ -85,6 +87,7 @@
 #define DW_PSSI_CTRLR0_SLV_OE			BIT(10)
 #define DW_PSSI_CTRLR0_SRL			BIT(11)
 #define DW_PSSI_CTRLR0_CFS			BIT(12)
+#define DW_AMBARELLA_CTRLR0_RESIDUE		BIT(17)
 
 /* Bit fields in CTRLR0 (DWC SSI with AHB interface) */
 #define DW_HSSI_CTRLR0_DFS_MASK			GENMASK(4, 0)

-- 
2.34.1


