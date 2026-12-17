Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524636;
	b=ACPo34EOYwXXJ2EUrGv+yhIEtGBZmI/2iaDAvbqPAWMoOOv+epua579p4oylsjpwbN0F
	 EpyVYBotaShkT8lh13YTubISYvhVZQMJnFKofLMSNnfpCNlvg/bL7sQXw9hvpan0taXW1
	 2wqQAgnbxBB+4msiSRDGSDTZzB+4AXBGjF4f8tDfndaEp/oGYp4bG69m64bNCU3Vbgc8n
	 kI0j0WzG2teUNCnUUeukZmCOq6ex8K4Ct+fWTYbgOOykfHvmw4SkGX3ZRBpNwaHWQIviZ
	 sOpvV0Ooxq3SttAokp7jhb6vnVaBsHPQEqQjnDC140O4YBWLYBO//nDIU1l/q8G1B/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524636;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=;
	b=AX42CxEn+y9Z/aArtWh53ttMbvaOo18diMXHGtIpIjzx/faD868HRWCtWSA2t3G3ZIzX
	 ulum+CwGhCdWucuUQ1hkcl46wcoHxg7D8bL+lX0Ma+IE1iccxbxniUnyiuxVKN2QThTUL
	 DSDmYm6BX4BmePsfWcv7mVgRqkPYtLwUbEtaOBY47QA76dVQAVSfiO3FIpgyWCT2UhljA
	 DA6Q4e7ahShyQyNCp4attsCA8cOLn8iOsTr7fwcXddRhwJH0AWlXQumQ2Jg3h3UyzpAWl
	 AQLULvNbCvdicE5WudMZiU2fnxeLJAvEJmEp/y3gSKfZ5gEEp8buvQJyPXm0Gk5R2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xXd2ZzMu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF5D606A32E;
	Thu, 17 Dec 2026 16:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF5D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xXd2ZzMu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6610E4E41A08;
	Thu, 17 Dec 2026 16:23:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3CD6060439;
	Thu, 17 Dec 2026 16:23:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6DC1D103C1FA9;
	Thu, 17 Dec 2026 17:23:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524633; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=;
	b=xXd2ZzMumISGg2nbbXTwSzlqXX7Hi3ZQ+pmpilSB2kUN7HHuFampgDwBQLjoppI2/oZDEm
	hK5uZhE6XSPRj5p2a5nlWJFwpYa5Sfx344TgJhlfZZ+k81CuqTp6GNBDRjoZ5KoaJ7P4eh
	wzaVyVx5DfzrqJJlT/tbnldeCvZK/M0lsMrPQugBgf2gkgq5OEkJesrIJWEQJy6RAtjcMh
	zK8X3A/JaG3ERRNqzCVNt12AnpG03zio6TFJjwDbG0CEVjq9+oOpZJIoZmK3hsTBRfGRaJ
	2zju9uWAc/DDBa/9YgANN90ti+1zmbPgmZzjYQKAPnvfZPcFU1ukoer73x+5mw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 17:22:54 +0100
Subject: [PATCH v3 2/3] spi: ma35d1-qspi: Reschedule during long PIO
 transfers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-2-d3ed245d2435@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The driver performs every transfer byte by byte in PIO mode, polling the
FIFO status between each byte. Transfers can be long: spi-mem operations
may span an entire block, and regular SPI messages larger than 4 KiB are
split into 4 KiB chunks that are handled back to back without yielding
until the whole message completes (eg. a firmware upload).

On kernels without involuntary preemption, nothing would yield in
between. Add a reschedule point every 4 KiB in the data loop for long
spi-mem transfers, and one at the end of each full-size regular
transfer.

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/spi/spi-ma35d1-qspi.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
index 1ec631afa403..fcbd18163d22 100644
--- a/drivers/spi/spi-ma35d1-qspi.c
+++ b/drivers/spi/spi-ma35d1-qspi.c
@@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
 		val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
 		if (rxbuf)
 			nuvoton_qspi_rx_byte(rxbuf, i, val);
+
+		if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
+			cond_resched();
 	}
 
 	ret = nuvoton_qspi_wait_ready(qspi);
@@ -598,8 +601,13 @@ static int nuvoton_qspi_transfer_one(struct spi_controller *ctlr,
 
 	ret = nuvoton_qspi_txrx(qspi, xfer->tx_buf, xfer->rx_buf,
 				xfer->len);
+	if (ret)
+		return ret;
 
-	return ret;
+	if (xfer->len == NUVOTON_QSPI_MAX_TRANSFER_SIZE)
+		cond_resched();
+
+	return 0;
 }
 
 static int nuvoton_qspi_probe(struct platform_device *pdev)

-- 
2.56.1

