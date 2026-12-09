Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837092;
	b=IqKvu/6RbsfqfBuarYEegZ9ytgd2TgMpcoVzjRrpBTSp4if8OFY9Sg2n0oDKGDNsvU8W
	 tjKxV75rZQeAValA497z1kQdCFwS3LTPj+0pXFprYLslm2X7nl7K7r9mhmQyzv4kOHejA
	 7vpClpUFKBOFcfRiz9WplmDb+Po8NVaNpijuGQY0TS5/phF16U0UQ/pb3PFdj0sYhOKfs
	 N+aiH1whEKYelHWn9mXkbWsaq5XS+O3YBUv5HZ2NFhtBlIpQjSGYoA+UE090uB1jes/ds
	 y2UJnRtTw3zhvp3VHzZMyg796xa7r3KVv5gx2D+C7jkVPp2M9n/ke4UDl0v4LvxktsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837092;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=SSxr8p8oCCuD11oWXLQw/5DkTawulRDbVsLcne2qcFo=;
	b=iQkVUfK9SUzzvDUh5DR15ByM1bdFkpPwih72zWp1CzG1G2h61/KuWdxFOZSnMf9FWnyZ
	 +dCnqXMXRR9fQcRNg45FAHsufM0LzevBdVEAWX2QaE44+EcXc/Efig/4zFQThEIcxeY+Y
	 MIbbA7o2IT+ybXmdUxAqv5Hl4O6CpM6hD2CNRasop0/+953/nYYtaOGfin3/cor1COoC6
	 sT6ZAp+HNs2olPq+rq2b5fZllY35PO5YgQICQO7zOHKjZyBKMbdcJvMA0b7WzYhfTQviS
	 D7QGXPgWL2t7+5cvZna2ST6/qVPXehFVsLqUgeIvY3xdamnRJykv+CL21A19Pb9L82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZDEzpLGA;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15453606A334;
	Wed,  9 Dec 2026 17:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15453606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZDEzpLGA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 58CB5C08CA7;
	Wed,  9 Dec 2026 17:25:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20A00601DE;
	Wed,  9 Dec 2026 17:24:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1B78C11ED1FEE;
	Wed, 09 Dec 2026 18:24:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837085; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=SSxr8p8oCCuD11oWXLQw/5DkTawulRDbVsLcne2qcFo=;
	b=ZDEzpLGAAqbtAA4NmZj7NCRblkYUjrU7EbC3TGHAkS6ZW5TTgoGVjGTe9VjHcsH5SljnZd
	+t14+f2eKOqeSeGWoCDKU+POCaczHThXrwCdZ2gLXjwD8ioQmdzhP3/DOjcGAwAaPsuNdr
	E8D2HGDX1lLURHDjeCicondaVhhLJLcf+dR9MPssKzvYx9PcOM1NPyXffP2iobDtt2j4hZ
	4u8InesBItTL4u+dou65xaEAhqS6cM7IKitmpOtajOi5z9FXQpaPFCEt410i03FGzg3KhH
	SnBykxzIRDmXmkci855Cm8Px+FWJNeb0GFVhYK9n+5B3upSgauqjptIoyjr3bg==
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
Subject: [PATCH v7 1/6] spi: cadence-xspi: Clear IRQ status flags before each transfer
Date: Wed,  9 Dec 2026 18:24:21 +0100
Message-ID: <20261209172426.209444-2-paul.cercueil@bootlin.com>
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

If a previous transfer did not complete properly (e.g. after a timeout),
chances are that at least some of the IRQ status flags are non-zero.

Reset those status flags so that they won't mess with any subsequent
transfer.

Fixes: 931e389ded0f ("spi: cadence: Add Marvell xfer operation support")
Cc: stable@vger.kernel.org
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v7: New patch
---
 drivers/spi/spi-cadence-xspi.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index fdc498471def..81fd9d550ef4 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -493,6 +493,16 @@ static int cdns_xspi_wait_for_controller_idle(struct cdns_xspi_dev *cdns_xspi)
 					  100, 1000);
 }
 
+static u32 cdns_xspi_clear_irq_status(struct cdns_xspi_dev *cdns_xspi)
+{
+	u32 irq_status;
+
+	irq_status = readl(cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
+	writel(irq_status, cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
+
+	return irq_status;
+}
+
 static int cdns_xspi_set_stig_mode(struct cdns_xspi_dev *cdns_xspi)
 {
 	int ret;
@@ -685,6 +695,8 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 	if (ret)
 		return ret;
 
+	cdns_xspi_clear_irq_status(cdns_xspi);
+
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
 	cdns_xspi->set_interrupts_handler(cdns_xspi, true);
@@ -834,8 +846,7 @@ static irqreturn_t cdns_xspi_irq_handler(int this_irq, void *dev)
 	u32 irq_status;
 	irqreturn_t result = IRQ_NONE;
 
-	irq_status = readl(cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
-	writel(irq_status, cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
+	irq_status = cdns_xspi_clear_irq_status(cdns_xspi);
 
 	if (irq_status &
 	    (CDNS_XSPI_SDMA_ERROR | CDNS_XSPI_SDMA_TRIGGER |
@@ -1309,6 +1320,7 @@ static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 				if (!cdns_xspi_is_stig_ready(cdns_xspi, true))
 					goto out;
 			} else {
+				cdns_xspi_clear_irq_status(cdns_xspi);
 				cdns_xspi_prepare_generic(cs, txd, 1, true, cmd_regs);
 				cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 				cdns_xspi_prepare_transfer(cs, 1, current_transfer_len - 1,
-- 
2.47.3

