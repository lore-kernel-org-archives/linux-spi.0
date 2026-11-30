Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.205.14.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056725;
	b=MvEk0T3A3Cp47vWrB3i/DvfTZrDc4C1iOpiTY5gxv2MaWMqT1Cd/1SP7WSQnpDHWUX0n
	 zsFGiazKwFkhbtUBJir8t0/cQHgi72GpldiXm+ED1Uf6q7MgEpNhF+xQdT92RAH9GTEPF
	 vBryL5NAoitnJePZKDcCGvGvYrwscLSSPAcBJAIez5rzGa0u4yXaJvjhkGFVnbEpQzEm6
	 tGkopX/0f62Zt6YaYZ+UWa7kNHu8plT/UJBZLGlwJdfbJVsXgo3sNpAbEy2TqwmX8U3s2
	 mQwwAms33KTvgli1FxTJax5ViSl3fgZ6HeqoEdvlmvU6ZXcvOwBUvwtmDblw+QE9aVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056725;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vCz3TeHzH7ZQ4gqdkgH4TXXRu1cwun3byTu0hn2V0so=;
	b=hBngYmCicYSNhGenYoR3Wehr4CBnuD3VkHT2zRuGZnimD8g4nlebZT03hhyCDnZwj+s6
	 TZT8f7fLTP2Wv5FA83dV31WVTpyzdSgJHQYXoOCVfUfRvX6ZWDhv2slC+UzIKjDFcqGve
	 11mCnUSgvW3keJsjSvRmdTFw5ktU8guarV2RoIDi8UyCeIOYSgj+pqcBUs0ZNRP8cZOk3
	 3Qez/ghlHB7GpTV8WesU8NhUr2gERRg+UsmFiVOhP4mvfpZ+xrHiFXId2UpDbZe3THeIA
	 wgaWBwA/fg3nKxKX9rhGdkQ37h3ti31S+/bfl6yMVJ4CVWVv0SLC/0Cunmny8KGBrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gpxsee.org;
	spf=pass smtp.mailfrom=gpxsee.org;
	arc=none smtp.remote-ip=37.205.14.76
Received: from mx.gpxsee.org (mx.gpxsee.org [37.205.14.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0EC606A335
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 16:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0EC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gpxsee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gpxsee.org
Received: from localhost (unknown [62.77.71.229])
	by mx.gpxsee.org (Postfix) with ESMTPSA id DD1D0C94EE;
	Mon, 30 Nov 2026 17:38:42 +0100 (CET)
From: tumic@gpxsee.org
To: Mark Brown <broonie@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: =?UTF-8?q?Martin=20T=C5=AFma?= <martin.tuma@digiteqautomotive.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] spi: xilinx: Fix broken PM suspend/resume
Date: Mon, 30 Nov 2026 17:37:14 +0100
Message-ID: <20261130163715.4835-1-tumic@gpxsee.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Martin Tůma <martin.tuma@digiteqautomotive.com>

Add the missing PM suspend/resume callbacks that properly reconfigure
the xilinx spi HW on PCIe suspend/resume.

This is required in cases where the HW is on a PCIe card connected using
one of the Xilinx PCIe cores (e.g. XDMA) like in the case of the Digiteq
Automotive FG4 grabber card (mgb4 module).

Signed-off-by: Martin Tůma <martin.tuma@digiteqautomotive.com>
---
 drivers/spi/spi-xilinx.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/spi/spi-xilinx.c b/drivers/spi/spi-xilinx.c
index df4ea99a5427..f9256978e175 100644
--- a/drivers/spi/spi-xilinx.c
+++ b/drivers/spi/spi-xilinx.c
@@ -528,15 +528,43 @@ static void xilinx_spi_remove(struct platform_device *pdev)
 	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);
 }
 
+static int xilinx_spi_suspend(struct device *dev)
+{
+	struct spi_controller *host = dev_get_drvdata(dev);
+	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
+	void __iomem *regs_base = xspi->regs;
+
+	xspi->write_fn(0, regs_base + XIPIF_V123B_IIER_OFFSET);
+	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);
+
+	return 0;
+}
+
+static int xilinx_spi_resume(struct device *dev)
+{
+	struct spi_controller *host = dev_get_drvdata(dev);
+	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
+
+	xspi_init_hw(xspi);
+
+	return 0;
+}
+
 /* work with hotplug and coldplug */
 MODULE_ALIAS("platform:" XILINX_SPI_NAME);
 
+static const struct dev_pm_ops xilinx_spi_dev_pm_ops = {
+	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(xilinx_spi_suspend,
+				      xilinx_spi_resume)
+};
+
 static struct platform_driver xilinx_spi_driver = {
 	.probe = xilinx_spi_probe,
 	.remove = xilinx_spi_remove,
 	.driver = {
 		.name = XILINX_SPI_NAME,
 		.of_match_table = xilinx_spi_of_match,
+		.pm = &xilinx_spi_dev_pm_ops,
 	},
 };
 module_platform_driver(xilinx_spi_driver);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

