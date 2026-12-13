Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.82.7.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158051;
	b=LQDzMyzCx5QPaCEvEKvUoKPtyIDpmzi/ZWh2dyY3PXWx3px2RJPPaTUTzMtpDUeR2Vte
	 yYUZ9096ycXe9cvgLkisBED6+79NoCqlQpm/qb1r3G1pLtWSNrgEJm4f1IdHQlak+C9mR
	 8n4jlHMWtEKMORqTJNPW4PLgQpYAgSpDt+Y4TSnr/HbceuaOZ0LZOLtS+IY8d/T76GGEb
	 0+mxOQjumnamRP0KTNZ8NTSI9bSgiQSFshTmw77kMVS2e+StWSwa2UkhIrgWvJFIUx3H8
	 LLurlexs33MxV1IdkjEVuy4Ay9fNuAjn2rKh6XqrSZxFT5spD2YRqsE2kCkCoJLGJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158051;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1gu7L0Qf4uL3qjgxNx4O6k1ZfuQWDhyS4FOd6tJNwvM=;
	b=mbfhhwqskRRHygz/1gLgDyj9/E8sXnzHxKJTIQHRdiQe0MDFhVR0vc0HlvXEpRJD0+vZ
	 fedGbZag2avcX9RvSx64rP87c4rzzDA7ygACdtrXRoKONI1ajRhLyQ96L0lT5KrDylgzM
	 TCMZ54fIQ1w7wYOGNn7UmP+ej+eGt/RPGQ56UNJ/XEnBm1d12aSUN7QD3pLFmEoFAcN9f
	 YKGRI/fOusVKeVTdg+l1xvK4MRp1rE4GDg3Dwgnrd5PVpo3tqktA6RuWQc7OyXuRCcNF9
	 9dXZNP6WIiZcX/YHQRCc5FlsNEL6Ss3MPxM5UespK8Iu2p2Qqa1HQxbMGTR2+H+1O1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kasad.com;
	spf=pass smtp.mailfrom=kasad.com;
	dkim=pass header.d=kasad.com header.i=@kasad.com header.a=rsa-sha256 header.s=mail header.b=fdHJeunz;
	arc=none smtp.remote-ip=140.82.7.10
Received: from mail.kasad.com (mail.kasad.com [140.82.7.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E720F606A31D
	for <linux-spi@vger.kernel.org>; Sun, 13 Dec 2026 10:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E720F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kasad.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kasad.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kasad.com header.i=@kasad.com header.a=rsa-sha256 header.s=mail header.b=fdHJeunz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kasad.com;
 i=@kasad.com; q=dns/txt; s=mail; t=1797158041; h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding
 : from; bh=9g48yNK4xXiuWvGkHczW3j/W3A4jtoDP347nOr1f7CA=;
 b=fdHJeunzayLEU1hXuenibCTZZxHw7CccHYO1jfjQLciQaok71SRPMcb42sx/ObTPNiciR
 sUo0UCZ8YJcNQEOXv7eQ0+ujjIQjCRVb/xMXBnUtWroLs9Dhc7JHFkuCLfDLe7LBkfpkPb9
 /X4DditFTOyjxtm14aWrcND3BH9zIaZfodAFEBmNNMe1NqHELfnappMaooKlf6hA1TKenT2
 p1qrYHiSqnxfaZo0xmhoTVYNASOxomAFEqy8K69+8gSXY2hVTVuUldQOxk/yo/HwX0WpOAw
 qFIbXxIpaoH84idDhAM1ULVHNTBQvykr88CUgMIJq+Uc+S/5EVs0acCF5BwA==
Received: from kk-optiplex.tailc45c2d.ts.net (unknown [195.252.220.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mail.kasad.com (Postfix) with ESMTPSA id 4C1971F584;
	Sun, 13 Dec 2026 05:34:01 -0500 (EST)
From: Kian Kasad <kian@kasad.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kian Kasad <kian@kasad.com>
Subject: [PATCH] spi: bcm2835aux: Support LSB-first transfer mode
Date: Sun, 13 Dec 2026 05:33:38 -0500
Message-ID: <20261213103338.381649-1-kian@kasad.com>
X-Mailer: git-send-email 2.52.1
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

The BCM2835's auxiliary SPI controllers have hardware support for
toggling between MSB-first and LSB-first mode, but the spi-bcm2835aux
module doesn't support configuring this (it only supports MSB-first mode).

Support the SPI_IOC_WR_LSB_FIRST option in the spi-bcm2835aux driver by
changing the bit order flag on the hardware SPI controller. Byte layout
in the FIFO registers is adjusted accordingly.

Tested on a Raspberry Pi 3B+ using the SPI1 interface to control a PN532
NFC card reader via libnfc (modified to use SPI_IOC_WR_LSB_FIRST instead
of reversing bits in the library code).

Also performed a loopback test on the Pi by shorting MOSI and MISO and
using tools/spi/spidev_test in both MSB-first and LSB-first modes with
different payload lengths and clock speeds.

Signed-off-by: Kian Kasad <kian@kasad.com>
---
 drivers/spi/spi-bcm2835aux.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-bcm2835aux.c b/drivers/spi/spi-bcm2835aux.c
index f6847d3a76de..550518c8fc8f 100644
--- a/drivers/spi/spi-bcm2835aux.c
+++ b/drivers/spi/spi-bcm2835aux.c
@@ -155,18 +155,23 @@ static inline void bcm2835aux_rd_fifo(struct bcm2835aux_spi *bs)
 {
 	u32 data;
 	int count = min(bs->rx_len, 3);
+	bool msb_first = bs->cntl[1] & BCM2835_AUX_SPI_CNTL1_MSBF_IN;
 
 	data = bcm2835aux_rd(bs, BCM2835_AUX_SPI_IO);
 	if (bs->rx_buf) {
+		// In LSB-first mode, bits are shifted into the register from
+		// the left (MSB side), so the most recent byte is 24:31.
+		// In MSB-first mode, bits are shifted into the register from
+		// the right (LSB side), so the most recent byte is 0:7.
 		switch (count) {
 		case 3:
-			*bs->rx_buf++ = (data >> 16) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 16 : 8)) & 0xff;
 			fallthrough;
 		case 2:
-			*bs->rx_buf++ = (data >> 8) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 8 : 16)) & 0xff;
 			fallthrough;
 		case 1:
-			*bs->rx_buf++ = (data >> 0) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 0 : 24)) & 0xff;
 			/* fallthrough - no default */
 		}
 	}
@@ -180,13 +185,14 @@ static inline void bcm2835aux_wr_fifo(struct bcm2835aux_spi *bs)
 	u8 byte;
 	int count;
 	int i;
+	bool msb_first = bs->cntl[0] & BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
 
 	/* gather up to 3 bytes to write to the FIFO */
 	count = min(bs->tx_len, 3);
 	data = 0;
 	for (i = 0; i < count; i++) {
 		byte = bs->tx_buf ? *bs->tx_buf++ : 0;
-		data |= byte << (8 * (2 - i));
+		data |= byte << (msb_first ? (8 * (2 - i)) : (8 * i));
 	}
 
 	/* and set the variable bit-length */
@@ -405,9 +411,8 @@ static int bcm2835aux_spi_prepare_message(struct spi_controller *host,
 	struct bcm2835aux_spi *bs = spi_controller_get_devdata(host);
 
 	bs->cntl[0] = BCM2835_AUX_SPI_CNTL0_ENABLE |
-		      BCM2835_AUX_SPI_CNTL0_VAR_WIDTH |
-		      BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
-	bs->cntl[1] = BCM2835_AUX_SPI_CNTL1_MSBF_IN;
+		      BCM2835_AUX_SPI_CNTL0_VAR_WIDTH;
+	bs->cntl[1] = 0;
 
 	/* handle all the modes */
 	if (spi->mode & SPI_CPOL) {
@@ -416,6 +421,10 @@ static int bcm2835aux_spi_prepare_message(struct spi_controller *host,
 	} else {
 		bs->cntl[0] |= BCM2835_AUX_SPI_CNTL0_IN_RISING;
 	}
+	if (!(spi->mode & SPI_LSB_FIRST)) {
+		bs->cntl[0] |= BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
+		bs->cntl[1] |= BCM2835_AUX_SPI_CNTL1_MSBF_IN;
+	}
 	bcm2835aux_wr(bs, BCM2835_AUX_SPI_CNTL1, bs->cntl[1]);
 	bcm2835aux_wr(bs, BCM2835_AUX_SPI_CNTL0, bs->cntl[0]);
 
@@ -483,7 +492,7 @@ static int bcm2835aux_spi_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	platform_set_drvdata(pdev, host);
-	host->mode_bits = (SPI_CPOL | SPI_CS_HIGH | SPI_NO_CS);
+	host->mode_bits = (SPI_CPOL | SPI_CS_HIGH | SPI_NO_CS | SPI_LSB_FIRST);
 	host->bits_per_word_mask = SPI_BPW_MASK(8);
 	/* even though the driver never officially supported native CS
 	 * allow a single native CS for legacy DT support purposes when

base-commit: 53da25576c1940c80e1f3760aa2faba806f9c09f
-- 
2.52.1

