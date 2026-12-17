Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507888;
	b=V0l9oBQVdc4+XpiRIcWm3mRwimExvFt+rx0JszkiEVwTR/FAiysu93ASMwmBpwgY37Ue
	 rJ9cDChChbk1l+oqkCIRmJ/6reVqztnVoEfcg5nF3mNdb6fVIqQzvbYblG1mkPIINCfAx
	 5HJdyESRhHMFviMXejpXSa3VjT7kr6p2Uqx5p+MHJEc9ABZXqFZkPEmP4Yyd3Hs8hzw5O
	 RezBNbDxrXqXsuiPUbxSwKUn/CP5Him918F0rDrMxm6geZ5D6ckP6PT6epLiQ2OsmeWik
	 UyTZLrVZW1X1UIFXqhEdQgI/6l3gnKEwE7oOpFwwrtrd+OWuUaDiFoFAUbpHHx/RGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507888;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=;
	b=vr6DLlie7RF7oVNRUsgqWZ165IJmBpfz1VdJjct4k3HyYMoVCSlLHIX/ifOgT8+tSTp6
	 q6CYolPxf5DwzzGbQbR+zGXzWVp/+9Rh6YDaxVbCFzFlzDuvr3uFK0JzSvJrwFQlvFFmu
	 CdN0OL8h/1ZumkfwvteK1sNpaUWJVlEYv6TuRharNgHOk7gmgFtgNWIyQIlizNTIJqJbC
	 K/K7OqlVgLLa3a6xEbjf1pma8FZsoaiPgyqPKaLYTh+FI9uQyHVJpguRfRPPjAagqLvlf
	 Qq4uJ2iu0Ii08KcvXKM50bUCnFgAM9kSxAhKkoaOuuFEyw9RnT1W1LosNn2aiylin9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BhCQww9l;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B8B606A33D;
	Thu, 17 Dec 2026 11:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B8B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BhCQww9l
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5767A1A1AF7;
	Thu, 17 Dec 2026 11:44:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E52A604ED;
	Thu, 17 Dec 2026 11:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB53A103C1197;
	Thu, 17 Dec 2026 12:44:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=;
	b=BhCQww9laiyVtv11UbDC/Qe8fsUvq8bDe8YJi+xuTNBlQoa+5Lz8zl6zKARbh/+b0yYKQG
	Evt/D2HzpkRQEQq1giaVY+q/4XVSzwL67bvXZpfY1J7r8uKqDeAw6veZanpo0mXrMkF+RW
	SMGs3QDJrticru+oczcZ2LwfGKxqigY/SzPb57ln28C6qLy/vPztae8RuQo/Ho7ANLZa3/
	srallSfLTLhXWD4BgTzX1bz4+yy6c8FalIDB7zw86BPD1fnExHmQbmJ15MWQJjwmbjieYQ
	tMDZPHU4gJtZjMY/ippiXjmqaYcmGafpOUFnArJdXLxAVxbTA32lyXPhFqKgBg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 12:44:31 +0100
Subject: [PATCH v2 2/3] spi: ma35d1-qspi: Reschedule during long PIO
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
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-2-49a7b573eb40@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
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

