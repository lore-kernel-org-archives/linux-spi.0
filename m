Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289086;
	b=AY4a2pG2me3F2IqtcBCPoFwqzfIpzFWVOLNWU0920E/GbOuj75JSJgHOOYJuX5DIPRvn
	 vxTygcmU7kLBqshjG5jyqMLQZyayfsMNWZH8UBJhPlXHM37CYlRQXiUaj52+wqh2FQ5Fr
	 +O5BTtLbYbDCg3zjYp+vr1L9g7mnP/WBbP2yKmL4YQ1GOtTMZb0OnTZmVr9QEM27D2/LW
	 VWrSTl/P8CfB8gHLjXRY+7Xe8ZQ6OBw1Z6h3ibFqcKtz/j4bQAKgSDdrSbHu3/pAWCVWk
	 Kkdb1AxKosvohPFMz9ok92YMxu0UGJ4MMuu7dYvzLu/KyjzFaqZLAhb2M0EPYCM5p1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289086;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=PDgtwhPsSn8mtXIsSqlx+h4m4rQUNsRbZ+vQqlZJnFQ=;
	b=UgGw9T8/UJ8axpJUfci8B5KS63ijl25TNGLkyRhtl4UafEB/wc7ijJ4PzFAnQ3Pb8eAz
	 +0xhdoM6y4PgHWAVaTu676/4pZB4mxuX5o3tDHbiaIzdM6hmS+0lNFBAKu3wIohHxE8rL
	 g2WuHemG2h7yZ7IiGVRwLKtDsJOhsab8MudV8s7xRy0OPiiFOgoxKTLZwX2adEB/fcl22
	 t0CoLd5ce/xNrMt86/vnVNSmtssjiNfUpr3LyjbWmOKIy6QpM26i5POdrrVRct7k+5o60
	 u6x4ORiDu2chU2yNtnSuUwNr8kjSeysBHSAZNQ4AGTSYupYLKddIpLL0/lbfq3lYtZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="rRWa/6L0";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BFC606A32F
	for <linux-spi@vger.kernel.org>; Thu,  3 Dec 2026 09:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rRWa/6L0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0EEBAC0133B;
	Thu,  3 Dec 2026 09:11:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF87E604ED;
	Thu,  3 Dec 2026 09:11:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7742D11EA1E0B;
	Thu, 03 Dec 2026 10:11:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289083; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=PDgtwhPsSn8mtXIsSqlx+h4m4rQUNsRbZ+vQqlZJnFQ=;
	b=rRWa/6L07vvM1tpLUSIedoiLxpIlFqA4ekt2vJMCRzuYZcU9OPzbGZU6tWj5J2Soln79+B
	Fd6MfEl+3xAoiErEyYfGpRQHE0/16/RUNmWNccriumIm0MnHYDSK8LhLQIayPS++t2LnET
	nnFQ20bfQrtRzp0NcV2y4pl5r1Wkm9diIf58afgl2K+KbjjUIIXwH2rkpkBNoBsj7ARqoJ
	IABcEwGHrbkncfMQ4cNJ8Vq7MIrs4uMvyYTNuPgp3v9yJvyAm2zPxlSviIkIG0IfoUSTqM
	ZrQtFnlFTRZTlWXDdKWnBfyaxrWkzlpmttfhjx5ZSgmVkrQXngXG38zqF1Jr0Q==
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
Subject: [PATCH v6 1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
Date: Thu,  3 Dec 2026 10:11:09 +0100
Message-ID: <20261203091112.9449-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203091112.9449-1-paul.cercueil@bootlin.com>
References: <20261203091112.9449-1-paul.cercueil@bootlin.com>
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

Handle SDMA transfer errors reported by the hardware in
cdns_xspi_is_dma_ready(). When a transfer error is found, just print an
error message and return false.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v6: Return SDMA transfer error after cleaning the IRQ flag, and also
    clear the CDNS_XSPI_SDMA_ERROR IRQ flag.

v5: New patch
---
 drivers/spi/spi-cadence-xspi.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index a42fab719b7a..d041f90321f6 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -1236,16 +1236,21 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	if (readl_relaxed_poll_timeout
 	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
 	     ctrl_stat,
-	     (ctrl_stat & CDNS_XSPI_SDMA_TRIGGER),
+	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
 	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
 	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
 		return false;
 	}
 
 	/* Clear the flag */
-	writel(CDNS_XSPI_SDMA_TRIGGER,
+	writel(CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR,
 	       cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
 
+	if (ctrl_stat & CDNS_XSPI_SDMA_ERROR) {
+		dev_err(cdns_xspi->dev, "Slave DMA transaction error\n");
+		return false;
+	}
+
 	return true;
 }
 
-- 
2.47.3

