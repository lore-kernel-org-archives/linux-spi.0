Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217740;
	b=ItpvvQD/eywr1rQ7hhnbEp/AwJFFGvxU9GxIAeEUiZZIPrmkJ1pooiJxnvb8cg/ln8R3
	 Wt6JpoxxpTtYPat0EwYqxzqJe2v2edklrnRNm/tWYTMPjBnZTGHdNPAIC6+n7eXVbEHex
	 chf2+uUhcOaEuaN9i+uqqvGZiJnd6E6EKDpSJS9p5bcjzC7W/VvTkL+za1vI0ahx7NkLY
	 zFBf1L7NpWtWxqAoFhSbGw4Ghcy9oiEfPb2e2FqfhehsdUY3/QHMq3YYdyimWL5nmrRzl
	 mQu/A1DrOei+PeWmw8HEhjvNyRwbErYM1254TG2PuJXXytmb9p2fyJ4Jhb7Gmhz3kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217740;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=E5AmlGZfuo6KcWvAZsD4gCCZ7H01zTANr3Ulgu+vpb0=;
	b=Cj8M7VKtEb/AiQ3vrtdwEgVFq6BG5/OayA6kXuhJsM8eU5NJ8zGcc2Dsp4AP7igh7Zop
	 ClJUR31u+WceF/s2lzXRzeF5yCKzyq2vGpvCfjdvZ3AOLKB5+PGKosPmsjgD6Y9nJheS2
	 41zlnh6Ke/ul5oDf4Ta2QEHEcC+gPSlhwVlYE8Qmo/gA+Of0+lCltth2+YfrzCr1U/1g8
	 mDqIsW9iF1v6QdOJ9IUatGKlj+i5+tlzo5Sdgyafx2DxnH5xdlQyADYMmojlgkVR3ZbAK
	 J6S/GkKV5yotGrV4BMqUTw0znmuKXTYUlqaXYa2SVIn8eSBRWshOvYIsd8pj5R5/7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nl3WOXQ0;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C470606A681
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 13:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C470606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nl3WOXQ0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9246CC01332;
	Wed,  2 Dec 2026 13:22:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 97A316075F;
	Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 27FAD11EA1901;
	Wed, 02 Dec 2026 14:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217733; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=E5AmlGZfuo6KcWvAZsD4gCCZ7H01zTANr3Ulgu+vpb0=;
	b=nl3WOXQ0eaz3VBhdF+1kRG5vapzFc3QG6BplOIxavZGkMqevUwsyouET0Doe+kfY+S4emB
	NV5P5iCIhCEcCp6KXDhaNX2ASIdh+SM6d7Z/YsvzUlt890mVwqTSA8C6kVjwrv1flxc/t8
	72LezpLeacKLnm+5PGpZR+ZzQhnu2IICKvuEGORG2GY2O43TsYrrU4HOzFm0OXgnZBQcQy
	gJUz6Oqk1/FQp6UEOCcaquUSKD0yLX4niz4ZgStxg1RwaP3dI2muo2fqFYJjIAuqfh5S9i
	clOiT6Lsq3b/8gChgb1elpY4FKNUO7ruuPeBfJs0yKFSjriDXxNgW6v289s8PQ==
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
Subject: [PATCH v5 1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
Date: Wed,  2 Dec 2026 14:21:32 +0100
Message-ID: <20261202132135.470814-2-paul.cercueil@bootlin.com>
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

Handle SDMA transfer errors reported by the hardware in
cdns_xspi_is_dma_ready(). When a transfer error is found, just print an
error message and return false.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v5: New patch
---
 drivers/spi/spi-cadence-xspi.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index a42fab719b7a..f5106df93355 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -1236,12 +1236,17 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	if (readl_relaxed_poll_timeout
 	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
 	     ctrl_stat,
-	     (ctrl_stat & CDNS_XSPI_SDMA_TRIGGER),
+	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
 	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
 	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
 		return false;
 	}
 
+	if (ctrl_stat & CDNS_XSPI_SDMA_ERROR) {
+		dev_err(cdns_xspi->dev, "Slave DMA transaction error\n");
+		return false;
+	}
+
 	/* Clear the flag */
 	writel(CDNS_XSPI_SDMA_TRIGGER,
 	       cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
-- 
2.47.3

