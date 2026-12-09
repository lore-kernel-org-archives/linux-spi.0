Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837105;
	b=eRBRRoLQ7pvONRApVdt6rSYrcmHuHJerCIH+54j99jLHPRghFq60R61Pk8lir+uLB6Sg
	 tg/7XdwabpYZlyw8uJK5OkbxwEU9ZIDpS325etzisKSX/+qaE8/a8xl4WQCt6r1WG1/iQ
	 3Ac9DMrLEg+NA0zTn4FE5CS/JBVxbKJEMmb9XXB90V0ABZu/ru/+gmHMeeUoYzu4fECJa
	 sHiXEzZE+2xH0Ip/OI9mF7xH82ttGZSTNFbn9olwUGoDdCA/coA7UmVIGy99Bc+zllObD
	 yp8EnZ9gWUHZmRBm0WTOzRSm5jpyJBtVJBJbF7tO+cxVDEdkLns8HpWRM498c/skAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837105;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=HlQn56iGlk8kbTXFcKkcSpJI3ej8zrbzV1atO/IZrTw=;
	b=pxtMCVwbtCkUdljQesz/spGKcGE0+IciEPFcMLvZ9z9ktaGPzJYzA9ZCX79xAkmnFVqK
	 66MAQq/mA99UID2uaazvuTlXRS/sXhIonv3OwcHUV8Tbn2YFv1GUoFLNSE8Fy2fY/v9qO
	 tBgjDezz2gBZIffsWLNws6wHVTUpaOGGKGoFANfQ60zXJCsLEi0H+T3waCFDMEnXoqE5M
	 RZsCktRPI7vNQLM04uBD/P33jcoN2L6DgJJaIgMp3oyS/N5n65YEpvWZIoHFEZPlYpW/s
	 UZTbwgJ+NZf8dSedb7Rll/QL8YGZwcCt1bxN/YKqFZN8qxTklVzhaKHVbs4zwnIA+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="wMSq/jiy";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35B9606A32F;
	Wed,  9 Dec 2026 17:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wMSq/jiy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A75981A13F3;
	Wed,  9 Dec 2026 17:25:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B8B6601DE;
	Wed,  9 Dec 2026 17:25:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2EB511ED18C3;
	Wed, 09 Dec 2026 18:24:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837098; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=HlQn56iGlk8kbTXFcKkcSpJI3ej8zrbzV1atO/IZrTw=;
	b=wMSq/jiy252p2o1t1XGaCVS3In0JDgTz/QCNDudaHa99gAdwbO5uqpmKxD4KUl28PSqFG1
	PmQCBRfpG2Qoir3jVAlSDV9olK2THeuBjleMb0Ia9qgOrny12JRQAH0wcBBjFjOZVdgxXP
	Qzx8XfrE8px8TKw7kV78LFtuMsAS1rmfxUFZ1efzMDMuOCRVseaOCtndBT/wD6fgNzY7Rj
	iKG6VGn0qQeG+kaokQqcfXeeu2rJJP6CCcOrfI7IeIP99qnHmgXbWiFH8paJ/U+xzKfoKy
	aePLsk8ZG0ECydgq4tGmrs4ADF6rm/d4+W9pw793LEXe+LZIl05gWQgJu9I4Zg==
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
Subject: [PATCH v7 3/6] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
Date: Wed,  9 Dec 2026 18:24:23 +0100
Message-ID: <20261209172426.209444-4-paul.cercueil@bootlin.com>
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

Handle SDMA transfer errors reported by the hardware in
cdns_xspi_is_sdma_ready(). When a transfer error is found, just print an
error message and return false. Otherwise, the function will stall until
timeout.

Fixes: 931e389ded0f ("spi: cadence: Add Marvell xfer operation support")
Cc: stable@vger.kernel.org
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v7:
- Only clear the observed bits
- Add Fixes tag

v6: Return SDMA transfer error after cleaning the IRQ flag, and also
    clear the CDNS_XSPI_SDMA_ERROR IRQ flag.

v5: New patch
---
 drivers/spi/spi-cadence-xspi.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index 8f03e104980f..6bd6c46c3bc2 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -1229,16 +1229,21 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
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
+	writel(ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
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

