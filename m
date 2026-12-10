Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916700;
	b=jKe/0MfgoCVZOuqxPXKbkdOaM+q8hxFzZLEdwmLMr05UgnqZSIet8O4PLlwbGJcGR4eu
	 lBCfa6McDxIF5++2dH4jQ4Eafvf4IBLk/XLiPfoogmzaoh3avigbQrVXcAEevFAoJYSew
	 xXJANE5uRFmbp+qeZvKQ+0uTDwIslx+ru8Oplqrr/bWlgp7F5Y5HztDJXhlFROxOJWuAR
	 NctSb6yflXgWuNRziy/WiGQkvc085O7q/EvGaFlzs/Qb7vUei3yx+upOxAMcK2yFyh8PI
	 G2HsP5qcQsNMH+8tpnFPe0lKbme6bg6qk6JzRG6ydDAfYBqfBWF/pAXVPXQFu8TAFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916700;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=QxCsEu2OdYvLhot/I9TQaECTtmpmeUuXPJKEUuQ0tr4=;
	b=x4Uxkn9C6TEvQFSHSBZb/0QAjX3YbRPKzg5ZUdkuLSCpsjh2QAUJlmReyqxZz0r3Sq5E
	 4hCRBqFO+yD5R4kbqCGhrj+XNnQpoGQJNasU9xyFkzb4IqheZ2QiZvgek3b3Xf8hQMzM2
	 zpydCp9DWOB8VHd4aO01Dt2tNBsn27R6LdrLjQx8hc6L92jzA4JN3JE5g8+ZMCBO923Hl
	 O0/1FDi/YENEjQWJOASPOa5vizNt9+1aKjNSdSPTZhqpN/f78d0OVfY9aYB1mkxxD8xfd
	 UnCSlspfUCB2UC04UoWhgTnQ3zrHEbl8hgnJCgAhzzhn1NeabOQmTBhv6H0mQ4eg6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Onf6tAgO;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F75F606A31A;
	Thu, 10 Dec 2026 15:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F75F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Onf6tAgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=QxCsEu2OdYvLhot/I9TQaECTtmpmeUuXPJKEUuQ0tr4=; b=Onf6tAgOAzcGrnO5GZMBzSjNq6
	PuY6ddQxSzZC+A4Jw3uFlpUjIprxVDwYMM0hN78VQP9bS4IZhkRw1nl3ViED/C36aJExx+JsN3V1c
	k+VoJTmgKi6oDMD2erEnlDlPWEHw+UQ5BPH6tT+WzeLi3kV8CS2xov5FcfXgo1lZWHbjWpTHgf0ai
	14kGeJS5BxT7hmczzDm/yX/oYoFPtbg9yVBfm1l2QKh26HNWA1FckssryTU63qj6fDv5xqbxNTlLL
	hVwP+FsSd/EPKBiUcc624mkBvp57ypTQ3ITnLIO0lKvSrztq2ptPkz8AdpsAhRVgQHBzx+XOf6HxQ
	yNFoxfPA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbg73-000cyI-0b;
	Thu, 10 Dec 2026 15:31:17 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH] spi: pxa2xx: rename local status variable to ret
Date: Thu, 10 Dec 2026 23:31:08 +0800
Message-Id: <20261210153108.27122-1-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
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
X-Debian-User: fourdollars

Rename the return value variable from 'status' to 'ret' in
pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
conform to standard Linux kernel coding conventions. While touching
those lines, join the wrapped request_irq() call onto a single line and
simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().

Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
overhaul, and LPSS restore for MacBook8,1") and rebased onto
spi/for-next so this standalone cleanup can be applied independently.

 drivers/spi/spi-pxa2xx.c | 48 +++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index 6291d7c2e06f..a7c16587f112 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -1274,7 +1274,7 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 	struct spi_controller *controller;
 	struct driver_data *drv_data;
 	const struct lpss_config *config;
-	int status;
+	int ret;
 	u32 tmp;
 
 	if (platform_info->is_target)
@@ -1330,15 +1330,14 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 						| SSSR_ROR | SSSR_TUR;
 	}
 
-	status = request_irq(ssp->irq, ssp_int, IRQF_SHARED, dev_name(dev),
-			drv_data);
-	if (status < 0)
-		return dev_err_probe(dev, status, "cannot get IRQ %d\n", ssp->irq);
+	ret = request_irq(ssp->irq, ssp_int, IRQF_SHARED, dev_name(dev), drv_data);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "cannot get IRQ %d\n", ssp->irq);
 
 	/* Setup DMA if requested */
 	if (platform_info->enable_dma) {
-		status = pxa2xx_spi_dma_setup(drv_data);
-		if (status) {
+		ret = pxa2xx_spi_dma_setup(drv_data);
+		if (ret) {
 			dev_warn(dev, "no DMA channels available, using PIO\n");
 			platform_info->enable_dma = false;
 		} else {
@@ -1352,8 +1351,8 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 	}
 
 	/* Enable SOC clock */
-	status = clk_prepare_enable(ssp->clk);
-	if (status)
+	ret = clk_prepare_enable(ssp->clk);
+	if (ret)
 		goto out_error_dma_irq_alloc;
 
 	controller->max_speed_hz = clk_get_rate(ssp->clk);
@@ -1432,21 +1431,20 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 	if (platform_info->is_target) {
 		drv_data->gpiod_ready = devm_gpiod_get_optional(dev,
 						"ready", GPIOD_OUT_LOW);
-		if (IS_ERR(drv_data->gpiod_ready)) {
-			status = PTR_ERR(drv_data->gpiod_ready);
+		ret = PTR_ERR_OR_ZERO(drv_data->gpiod_ready);
+		if (ret)
 			goto out_error_clock_enabled;
-		}
 	}
 
 	/* Register with the SPI framework */
 	dev_set_drvdata(dev, drv_data);
-	status = spi_register_controller(controller);
-	if (status) {
-		dev_err_probe(dev, status, "problem registering SPI controller\n");
+	ret = spi_register_controller(controller);
+	if (ret) {
+		dev_err_probe(dev, ret, "problem registering SPI controller\n");
 		goto out_error_clock_enabled;
 	}
 
-	return status;
+	return ret;
 
 out_error_clock_enabled:
 	clk_disable_unprepare(ssp->clk);
@@ -1455,7 +1453,7 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 	pxa2xx_spi_dma_release(drv_data);
 	free_irq(ssp->irq, drv_data);
 
-	return status;
+	return ret;
 }
 EXPORT_SYMBOL_NS_GPL(pxa2xx_spi_probe, "SPI_PXA2xx");
 
@@ -1483,11 +1481,11 @@ static int pxa2xx_spi_suspend(struct device *dev)
 {
 	struct driver_data *drv_data = dev_get_drvdata(dev);
 	struct ssp_device *ssp = drv_data->ssp;
-	int status;
+	int ret;
 
-	status = spi_controller_suspend(drv_data->controller);
-	if (status)
-		return status;
+	ret = spi_controller_suspend(drv_data->controller);
+	if (ret)
+		return ret;
 
 	pxa_ssp_disable(ssp);
 
@@ -1501,13 +1499,13 @@ static int pxa2xx_spi_resume(struct device *dev)
 {
 	struct driver_data *drv_data = dev_get_drvdata(dev);
 	struct ssp_device *ssp = drv_data->ssp;
-	int status;
+	int ret;
 
 	/* Enable the SSP clock */
 	if (!pm_runtime_suspended(dev)) {
-		status = clk_prepare_enable(ssp->clk);
-		if (status)
-			return status;
+		ret = clk_prepare_enable(ssp->clk);
+		if (ret)
+			return ret;
 	}
 
 	/* Start the queue running */

base-commit: 28245317915fca6083f029aa48891b4bf586fc2f
-- 
2.39.5

