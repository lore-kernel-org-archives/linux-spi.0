Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429786;
	b=XoSx198fFGtoXLNbtXaWl34uxXQv6YOS3AewaZvcJ1Gw0KrPApWQXqHHCdOEXon2M7ug
	 QSOjAu2G6a8iBg3lJyFJJ6H4hFYIM9U3Viyq3vWnXJhsdWhcH1ihtvqjUOjPCdCInUKye
	 +pKffv9OaPOdMLFECiy0GAdLm6S0+aPds8LV0KaWB1DdVwuBGgsgEMkTP8EmZ5L9RN/fA
	 fuC4w5ORahoTA1RZD1Hj3f6KDutK64TtRQJn4SQlU2Hzdhi0UiiJysDpxA6BCO1a+8ukI
	 MBe1MNjNTVCiFRjrYdgRfHS2/917qSnh1QajujGJAFmtbE2HqPIea1jg4hZ3+nodz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429786;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=9TPEtbBin8/wjUF7sfRsIyNbNf4PVCe+zhyT20tHDD8=;
	b=OsTQtYaLfWKErQjUoJes0JH8+snWqom/8kqrrepgyESSte3pxfbumPwE4/50ioQV+W4G
	 fH20pSvPWrA3Kz65TXOesRFxz98tvoixfV1x9FWv7XaxX9IVgFjYAZyeZ62SvfBc4Pi8w
	 WPg0nnbYXBeob4oKdmtKx+H1Aq8zo3ZAW9hoqePqxjox3QTzIAKgygCVWOzbo3GK89X5i
	 VrdVrf5eGiD0nf9Oxeukq0/fYGLNt0TvE34F1SjnycsqHtHKGNdNrJxRSQe5Au4l1HegN
	 0mYzibL86YHA/6wOEJVipubvZBA2/l0DeqaiX1sM4o8gvQ/AfgRnyCyfsQHZGjOOBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dNBV7SJv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D85606A329
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 14:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dNBV7SJv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E537A1A1AE1;
	Wed, 16 Dec 2026 14:03:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B30E460887;
	Wed, 16 Dec 2026 14:03:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 91CCB103C1D3A;
	Wed, 16 Dec 2026 15:03:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429783; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9TPEtbBin8/wjUF7sfRsIyNbNf4PVCe+zhyT20tHDD8=;
	b=dNBV7SJvZgyYC9uMa93IlsAt7Ljsrror88QXIK+6xHnxEb1at3a/BpVJKwRO9rb7KlJ2Dx
	5UNrBOmp/3qymkedSCwXsy7GK9nLeMqMbaEWmh64Z9mwBdjaddU820SbJ8vfeJ33vBITcA
	P6riAL1GoVaM4fKCVVVjR83Ck7rbSZ/c4S6bBkguhRBdrPr65ayW/ceTTnjnnc9SFFMBZC
	jP+JAaJmjdixxKLXHVf/0EluCuStWBz0R+V22EsbaOJoEsNmi2OwKj7MmGjEjI4Iut3kbw
	TS905/yTpM3dV+JYs6Lwqbi1gJtMPA2cdEDUA2wUDqC8pflx3WHnOkgsHMaD6Q==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:24 +0100
Subject: [PATCH 4/5] spi: atcspi200: add optional platform clock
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
Message-Id: <20261216-mt2824-spi-v1-4-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
In-Reply-To: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
To: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Some integrations gate the SPI controller's platform (bus) clock
separately from the functional clock and require it to be enabled for
register access. On the Metanoia MT2824 this is the CFG bus gate.

Fetch and enable an optional "pclk" along with the existing functional
clock. The functional clock stays the unnamed first clock, so device
trees that provide a single clock keep working, and "pclk" is only
enabled when present.

Keep the clocks balanced across suspend/resume: enable the platform clock
before the functional clock on resume and disable it after on suspend.

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/spi/spi-atcspi200.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
index 07ae67f2aa3f..e2a6435b555e 100644
--- a/drivers/spi/spi-atcspi200.c
+++ b/drivers/spi/spi-atcspi200.c
@@ -110,6 +110,7 @@
  * @dev:            Pointer to the device structure.
  * @regmap:         Register map for accessing controller registers.
  * @clk:            Pointer to the controller's functional clock.
+ * @pclk:           Pointer to the controller's optional platform clock.
  * @dma_addr:       The physical address of the SPI data register for DMA.
  * @clk_rate:       The cached frequency of the functional clock.
  * @sclk_rate:      The target frequency for the SPI clock (SCLK).
@@ -133,6 +134,7 @@ struct atcspi_dev {
 	struct device		*dev;
 	struct regmap		*regmap;
 	struct clk		*clk;
+	struct clk		*pclk;
 	dma_addr_t		dma_addr;
 	unsigned int		clk_rate;
 	unsigned int		sclk_rate;
@@ -735,6 +737,11 @@ static int atcspi_enable_clk(struct atcspi_dev *spi)
 		return dev_err_probe(spi->dev, -EINVAL,
 				     "Failed to get SPI clock rate\n");
 
+	spi->pclk = devm_clk_get_optional_enabled(spi->dev, "pclk");
+	if (IS_ERR(spi->pclk))
+		return dev_err_probe(spi->dev, PTR_ERR(spi->pclk),
+				     "Failed to get SPI platform clock\n");
+
 	return 0;
 }
 
@@ -838,6 +845,7 @@ static int atcspi_suspend(struct device *dev)
 		return ret;
 
 	clk_disable_unprepare(spi->clk);
+	clk_disable_unprepare(spi->pclk);
 
 	return 0;
 }
@@ -848,10 +856,14 @@ static int atcspi_resume(struct device *dev)
 	struct atcspi_dev *spi = spi_controller_get_devdata(host);
 	int ret;
 
-	ret = clk_prepare_enable(spi->clk);
+	ret = clk_prepare_enable(spi->pclk);
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(spi->clk);
+	if (ret)
+		goto disable_pclk;
+
 	ret = atcspi_setup(spi);
 	if (ret)
 		goto disable_clk;
@@ -864,6 +876,8 @@ static int atcspi_resume(struct device *dev)
 
 disable_clk:
 	clk_disable_unprepare(spi->clk);
+disable_pclk:
+	clk_disable_unprepare(spi->pclk);
 
 	return ret;
 }

-- 
2.56.1

