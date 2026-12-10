Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878010;
	b=ZCZCGeCO4mVpDcOzIz2PcpdbejrHL92AE/bIqRT8nPrv3BBJl7GBOFbcE72nfasZ56Ap
	 OunY+TLIcBSa9X1PNebADocmAqwl1JX4xNqjPv0elKb0bkKi5qfO7bu0DDrQ3zSA2f4cM
	 XfNa7PeqUQOcYNOG07D+ViHN/ScMlv2GhV9uD0/BHpZaGo/jf/y4imMBvZ2+Sap1xIArx
	 2oZo0zO25Qq5hcl0tT92MUpRnYMa+v1jrNpWYw/LSXbCT8+jUA2qmONh/hXymfjnPvXKp
	 bnbniUMaTMH+25hceSOssB0AgBVEjPqIFLFy59dWlIhsXZiymvL0G/PYCbZLaSHMv6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Br9I9rWqhHDeFjhzdP/qq43nv9u4FoOiy1IibP1yue8=;
	b=0DexSsGz1u7Apn+S2BZ2hFRaB67RfBcwGU7XStr+/ijUBlcxoxKZ2fD+XG/xT5HaTEP1
	 PonLmbCe9UUSXnH7se03JINK3bi18q7NK6Z5qm2T1b3ty92ll63uFqvByUNfrJdVshheT
	 T6SWCzYghGphFgznjMkxtOAirIJFiUCM79s4+BTLJZKL5QPdEkXa+qKzvo1UPD4UutQT7
	 L71DIjb5I+7J1ThQbgpAhyEidYl93o8LT0YtdDLjEF714LaMwfAfBph14Z/6X6IhtP0Zg
	 1LF8eNEQ258GexJFVzTvPz4HOB5xH2yy+5631pTSj+O7fkg9tIDxZVrlAqybxttSBGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxfLUB9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68566606A338;
	Thu, 10 Dec 2026 04:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxfLUB9W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878010;
	b=lIQ68V/JDbQucz6tZXW+1FNZhK2dUe+y6hRdMy2417Tn9cjXS5qQTJsxDX6oFu/OGEYm
	 yRBeFoB+R1+hxOaOSZ7oM3sVqYLZY9XIfWqA68fUZRzSrue1bDIT65Ck9RHS0wqPZXnwL
	 WkuNVxGXU6YdqQXL9pOmdBhkrFPdOt3iTeoC9xGdsXIgehXzNBEtzK1pfjnbBdSsZh0PG
	 iskVH8bMnW2cL1JH6464GwXgq1kchEGBz15t7MobuEXwmf6fdvbLaHT63wx3MU7U1B6Ag
	 3l9q+lBCfbo2VhElhqGeR2yUReaWpxDUYFKZQql2A3nOMhXTWslb+eMttflb7J5N+DQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Br9I9rWqhHDeFjhzdP/qq43nv9u4FoOiy1IibP1yue8=;
	b=utNwx2YjK06xt2b/qoYGRNs4SzCWc7pHhuDMT2Y821qnfakHmwQCAVn3Gda7vHQSifDv
	 s/z76BOLGww6z72eDJ6yDI4Cdlt46gHBzy6Cw1WVEMA914eszvBdLmR1YHY2rIvRjCTni
	 zj2lIGLCz2Eq+4Yhb1umEYBtJA/gQeKcPNAJIxa7gV2GzQwe1WhnKnegw+C2ISp20QyTf
	 hLbHTYItFoil/70jBqF7WPEGuMA6VxpRr+wFW0GLCT8R0IDXQ6rsIf5475Qo3/KMNkPrh
	 dqnRkPLu4J3jVQ1f0FcSSu7GFadQR5tE40Nf+gdQ62zNp9oDg6wqenrOklJmjLgWvHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65E301F00A04;
	Thu, 10 Dec 2026 04:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878010;
	bh=Br9I9rWqhHDeFjhzdP/qq43nv9u4FoOiy1IibP1yue8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hxfLUB9Wim/PEJPI1IZwWUUJPQYLNSg2r71NAIGNmK9+Nd76hlfBzOq8wFCH+z0E9
	 rrXWxQljp8jNE03T5IdWkAYeS3gPbBOrq89qVZAa4f4Q/aD8iTThc1VqbHC8iRLxUg
	 SouQaIcvpUR1uR05JiewBaO43npxQrS/ejk+0JkR2xI/vbDp7uP8k2zJ7IAOyD6/Ey
	 2iYpoU1kUuu79zZso+jW+al+elk75N2KGzImVw22sNx9DXXcewhltr3ZEYpc3zLPjB
	 q142wMXSWFc7MTyMpB90fdaP/rJ2av9hBGMEQDm7Y8WML3tEKTJACgn268r/O1ypwL
	 Y+E3QSvQ81Gmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBF7D51DA2;
	Thu, 10 Dec 2026 04:46:48 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 10 Dec 2026 12:46:34 +0800
Subject: [PATCH v2 2/2] spi: dw: add Ambarella CV75 quirks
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
Message-Id: <20261210-cv75-spi-v2-2-8a2d99a83213@ambarella.com>
References: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
In-Reply-To: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878006; l=2489;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=aEgyijxN9g2mcGk9WgymZjK6MYqAWw670YfHkcAd7p0=;
 b=4bLZQuU0GA/wgONMNdAJs6NEiCkR3A6/7jfQFrZXv/bh4gY46hO5PWvuQmMx1QuqWy2r0bNB9
 IlIe7VQn7RnDeMIRygeu0wsMT7J8QwGwfYYQ6Lrq2CmsEzU2HYsZhZg
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
DesignWare licensed block, but close enough at the register level to
reuse spi-dw with a small platform hook.

IMR[10:8] are Ambarella-only and reset unmasked, while
dw_spi_mask_intr() and dw_spi_umask_intr() are read-modify-write on
the [7:0] byte. Bit 9 (transfer_done) is master only, fires at the
end of every transfer, and is never serviced by spi-dw, so leaving it
unmasked keeps the IRQ line asserted. Clear IMR in ->init() and on
resume instead of touching the shared IRQ paths.

TXFTLR does not support the generic FIFO-depth probe; the FIFO is
32 entries. Set fifo_len in ->init().

This patch is PIO only; DMA is left for a later change once an
Ambarella DMA engine is available.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/spi/spi-dw-mmio.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/spi/spi-dw-mmio.c b/drivers/spi/spi-dw-mmio.c
index 665805dea360..f4f6f8ad7d3f 100644
--- a/drivers/spi/spi-dw-mmio.c
+++ b/drivers/spi/spi-dw-mmio.c
@@ -220,6 +220,32 @@ static int dw_spi_pssi_init(struct platform_device *pdev,
 	return 0;
 }
 
+static int dw_spi_cv75_resume(struct dw_spi_mmio *dwsmmio)
+{
+	dw_writel(&dwsmmio->dws, DW_SPI_IMR, 0);
+
+	return 0;
+}
+
+static int dw_spi_cv75_init(struct platform_device *pdev,
+			    struct dw_spi_mmio *dwsmmio)
+{
+	struct dw_spi *dws = &dwsmmio->dws;
+
+	/*
+	 * Ambarella TXFTLR does not support the generic FIFO-depth
+	 * probe. The FIFO is 32 entries.
+	 */
+	dws->fifo_len = 32;
+
+	/* IMR[10:8] are reset unmasked; the generic mask covers [7:0]. */
+	dw_writel(dws, DW_SPI_IMR, 0);
+
+	dwsmmio->platform_resume = dw_spi_cv75_resume;
+
+	return 0;
+}
+
 static int dw_spi_hssi_init(struct platform_device *pdev,
 			    struct dw_spi_mmio *dwsmmio)
 {
@@ -522,6 +548,7 @@ static const struct of_device_id dw_spi_mmio_of_match[] = {
 	{ .compatible = "mscc,ocelot-spi", .data = dw_spi_mscc_ocelot_init},
 	{ .compatible = "mscc,jaguar2-spi", .data = dw_spi_mscc_jaguar2_init},
 	{ .compatible = "amazon,alpine-dw-apb-ssi", .data = dw_spi_alpine_init},
+	{ .compatible = "ambarella,cv75-spi", .data = dw_spi_cv75_init},
 	{ .compatible = "renesas,rzn1-spi", .data = dw_spi_pssi_init},
 	{ .compatible = "snps,dwc-ssi-1.01a", .data = dw_spi_hssi_init},
 	{ .compatible = "snps,dwc-ssi-2.00a", .data = dw_spi_hssi_init},

-- 
2.34.1


