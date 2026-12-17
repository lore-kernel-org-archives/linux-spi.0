Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524634;
	b=Vs186q+BCxtGI1YISA2QPRZgndI8+Ilfyvekxc+g4vrlLw0PyTQn1tKiJqx5Chb8iMxV
	 IuqXh3ybl49XxIC79YI2MqitqF9sLuez9ybxp8MhovdinU1Qc9ZENDTaDV6QWu3oRm1Yj
	 OuWjtupM4ZUeyUrgA7Kd7a3rLx9bRJZwwlnnyHS8uRSJuK5cqo/2HnTwLQ0Wv1vwQB5bo
	 /6wG5wM2Z74SwgajRkEnfrsuCvYxySzOp2KIM+qSLfmZkTVfmbF+Jy1ZValZcdQF/V90z
	 Y92D8BFQfzQWHVgi8nvr3TN6hs5BYCIMjp4ZQVO0WTV+rQSwD+yGX4r+IieFAiVkbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524634;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=4Fl6hSYdRmHxioKQXy0aWHcOLOz30ocAsYfDdFxc0RU=;
	b=oCXaMPJCrsCxl/sqiBkQgPdTtL/5GrKGBcLuEpFTfytgoTykyfjFfMbR+dq4fan2zJZT
	 2QsSNSH7y48jF470Mk09y9Wa5V4Fl3oQWzHB04/X8VVMfkWy1adYZRrt+EtdY8BJzXQwc
	 NgonIG0CasaIhVcSXLTROzplT9d2NpsezsXdO/zzelMXW92Rjxd3O4AEZv4+ny1VmnxBi
	 rvSGbmWD/9QtGRjmK4nKjePNVDmLpVzFf6qjquRaag7HOI6uPqywNSQuWQ0HvanNAiWve
	 eY1kZC81pnza8+6Fxy2b+EYieJTDMshAQ94wMMs9HZWfDIk2kxp7OY7vMA1NOmcd2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QdUXhqgC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7489E606A33B
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 16:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7489E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QdUXhqgC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 547FDC072AB;
	Thu, 17 Dec 2026 16:24:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B60AA60439;
	Thu, 17 Dec 2026 16:23:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 10715103C125F;
	Thu, 17 Dec 2026 17:23:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524630; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4Fl6hSYdRmHxioKQXy0aWHcOLOz30ocAsYfDdFxc0RU=;
	b=QdUXhqgCh/xlQxBC6VcQ+08IbXITnv4KQ1lZf/ui8Wh682yXOyjJcxVwgyXIqNs+cN1QWD
	o24dUOEoWvEI0LCvBIunojE6oNvWkUUfVooX3w6zC31xzHeaVJPTrjJ5hrgB1Go8RnvQ+H
	1bCIFTAFNYHYfUB2aO5dVI9ocMZFZTqHcS51rYaNzQSuL1+Svcc2ayrT2ZAGHXatb4vum7
	nzaNwZmVRhyI0F+aSHoBcoy8EJ+O+aeRwzl1mX+d9e/yAj68/uh4nNokA2icJDVIYjNoZ3
	F9G1B1vVlhlJzMWU/Y8rs6APHu8LOQb26flX5UW0VrGajt6impi1wy34BEEzKA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 17:22:53 +0100
Subject: [PATCH v3 1/3] spi: ma35d1-qspi: Drop a pure software limitation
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
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-1-d3ed245d2435@bootlin.com>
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

