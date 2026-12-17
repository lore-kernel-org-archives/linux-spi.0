Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507886;
	b=N0qdIk73hT1Rzd7tJmFJ6Hc29xYbHbmXH23oSMRV8H3FTmIk8hIzE/DSUov98Lr65G0T
	 W+t67MU854DqgoMOiGryDatSZ07EhMWhmbzT9+/ygNZHK+mp2RQcn+EyiTZj/2uhpMhqb
	 9Z7miqdiZslJgyd5CVx/mwDQo3YVzD6LvIbbdjrj+7XdTyvmkcHRFiw4iWFh+CoZF26sX
	 yXrlIsBbeIRwXGgy2n53qnRusxMU1Y86ysT7kj/VMgzes3koCRihBtOu1YHPvHX1ms7V3
	 UKNOTecOGSxuLaxXpGj06p0viEXc68HTp/GiR1umHTEYe9RT7YMo6AcWYL2w2kGg8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507886;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=4Fl6hSYdRmHxioKQXy0aWHcOLOz30ocAsYfDdFxc0RU=;
	b=1H8BkgZP5BfmRmB7LTjD22xWugcKHMZWnX8rr0TGBh4EjvPCPimU8qa+sTM9GF2G2t1G
	 KF7czP1ZiUYXfnWaygmpg1+vjFeq10H0QZAPAtD0+9pZuSdU08XmbVeHALOUasl8Ei1pH
	 MRCzpADM/VIC4x9YPvMC/iNehnikNcjVLPpZRdXg1NAF16YD/n9+43NchYoyK7hjZKawD
	 gX+2LrEKHNn/3E6HAoiI6/8kDvY78bZT547Nje7yymXQyItooKlMqYs/txSsqK5B2IVMM
	 sQCbxC66CaW04uAzLVRMcsAYbA0c80TfPPJGcaEHUj0fS4T/JYtyY7+njaeFyzKGrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T3lhMteI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2985B606A333;
	Thu, 17 Dec 2026 11:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2985B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T3lhMteI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E27C1C072A2;
	Thu, 17 Dec 2026 11:45:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6222C604ED;
	Thu, 17 Dec 2026 11:44:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1F253103C116F;
	Thu, 17 Dec 2026 12:44:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507883; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4Fl6hSYdRmHxioKQXy0aWHcOLOz30ocAsYfDdFxc0RU=;
	b=T3lhMteIKaSmJzdLs4Ui5/NV+qskVCFurXN1KSZpq1oO5HCysGNbN55ObhgaoSFS6JCLsJ
	INFwajy49F/fow5ISreiPoJQ51RSLkSTKBUHb/Dx4RgSdvIPyZGUAZ+t0xxkByH07ylGWo
	B6R51RwnfqYlJQS1eOKFJDmz2gnOaCM6GNAigLmddGHPlhcOFtyKpLgZZEqCKvc8nyOtXp
	ZPvhx8W+GrWFCIlMpvc6dQKkQbpWou/zD0YKi5SN5y+vHcq8LC51Y+CtWVyEQXrVin9sn3
	OaLlA6/CZQtA3kZuUDCyLGFH5Rq8OPNDA6Xan+79hfvIS/595r3b6HMjySuiZw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 12:44:30 +0100
Subject: [PATCH v2 1/3] spi: ma35d1-qspi: Drop a pure software limitation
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
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-1-49a7b573eb40@bootlin.com>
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

The controller has no documented limit when it comes to the amount of
data it can read in a single operation. The current limit is purely
software and prevents continuous reads. Some of the limits may be kept
for use with the normal SPI API, but do not make any sense in the
context of an optimized implementation for use with SPI memories.

To make sure there was no problem with my approach, I wrote a test tool
(link below) and ran a hundred tests over dozens of blocks.

Link: https://lore.kernel.org/linux-mtd/20261030144108.2211604-1-miquel.raynal@bootlin.com/T/#u
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/spi/spi-ma35d1-qspi.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
index 0644bb2990b8..1ec631afa403 100644
--- a/drivers/spi/spi-ma35d1-qspi.c
+++ b/drivers/spi/spi-ma35d1-qspi.c
@@ -295,9 +295,6 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
 	if (!len)
 		return 0;
 
-	if (len > NUVOTON_QSPI_MAX_TRANSFER_SIZE)
-		return -EMSGSIZE;
-
 	ret = nuvoton_qspi_reset_fifo(qspi);
 	if (ret) {
 		dev_err(qspi->dev, "FIFO reset timed out\n");
@@ -386,15 +383,6 @@ static size_t nuvoton_qspi_max_message_size(struct spi_device *spi)
 	return NUVOTON_QSPI_MAX_MESSAGE_SIZE;
 }
 
-static int nuvoton_qspi_mem_adjust_op_size(struct spi_mem *mem,
-					   struct spi_mem_op *op)
-{
-	if (op->data.nbytes > NUVOTON_QSPI_MAX_TRANSFER_SIZE)
-		op->data.nbytes = NUVOTON_QSPI_MAX_TRANSFER_SIZE;
-
-	return 0;
-}
-
 static bool nuvoton_qspi_mem_supports_op(struct spi_mem *mem,
 					 const struct spi_mem_op *op)
 {
@@ -560,7 +548,6 @@ static int nuvoton_qspi_mem_exec_op(struct spi_mem *mem,
 }
 
 static const struct spi_controller_mem_ops nuvoton_qspi_mem_ops = {
-	.adjust_op_size = nuvoton_qspi_mem_adjust_op_size,
 	.supports_op = nuvoton_qspi_mem_supports_op,
 	.exec_op = nuvoton_qspi_mem_exec_op,
 };

-- 
2.56.1

