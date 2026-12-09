Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837107;
	b=22XqhAfEPTQuS0+U4GhQ5zzj21AAZu4SH3bO55MNNCEq/+zTZry03HWQ8pu5oejcMVDV
	 6+4Z7/Y6TQTnpLStyi6KlEsMdkW3Ta6LBEnAdp+OaWYQTIwboAZMvo5VJB3iYNvlz+S9M
	 2DVxYrQ0SrT5xEEStB1QytMv5j4ox5rlfRRsvIachlqxxl3DX3X+XfYJYbpZ3vVOSjNBm
	 IKXzAwACZ10qQFKV+dxI8Nb8ILVQE3GBf9xQE/ERJUqkgWPct+wLkqt49w5LBZ0DyWvCu
	 /H2xbNoU7sGvSGgSAlJPVedy7/zI4XXzQ7CEfzdP3dS1Ie69roT0TKrg0h5tqPzswKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837107;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=RCNI94jg3pmtqA/O4f1DM036/wUtwq1dagMx6jbxfPY=;
	b=c/wFxGnnrzdvlN626Kcx8OS//JnhkwmWnBlTkX/1zsTpMd/g5TW0Q4VDvCUt1B29Dh/u
	 tiOE2S1CXBsG7sD5/Tzd1F8abjDpSwli7DBG4b8cBEkLeOCLusCo+vpymjovu3XMQSQIY
	 AhNKH2l6ObGLKCnjYJAOveads5xFQHpS944cVQQ4dBaSYoZieXeu94+M2KqAMwzHPtfPV
	 xiSW8z7rmL6icHc+2ihNs3Kr3GUgBUp3q9n4UIBdN9CHXHFavG/nXD9Vj6AiA7pj3WamM
	 oUTdK4ximXLKzXamKYhIhPl8Iha9EM+GrpYLzA1m+83weccKMfa88HfTPNx3wL9vXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OtV3EdbO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BBC606A330
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BBC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OtV3EdbO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DFF011A19F5;
	Wed,  9 Dec 2026 17:25:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AC472601DE;
	Wed,  9 Dec 2026 17:25:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD32711ED1FFB;
	Wed, 09 Dec 2026 18:25:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837104; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=RCNI94jg3pmtqA/O4f1DM036/wUtwq1dagMx6jbxfPY=;
	b=OtV3EdbOJ27qP5+0NdBj0tgSOHXho9ht3huSiGmM5g4j91dLeJphsoOlg4tOACwqPKI6Vj
	5ZVpOG/CCe0qh8x3J+PqATlxloURv9r8igvy4TTabP3Bl+k536zeRxsRmj5MJ+fmHbLfQc
	7jdjqtz8TV2IRICrThyCsUOo7PLiRFDy9qST96QRl9w0C12GR3EwfPsX26TEa6klPkUexd
	h+kmYRHB38PD2iB7mxoa8zJSwqC1t/8LvJWFfpinjmUv+nlaWxrylGAKHd3c6w8Ujxh2RZ
	5JTttQCvZ6qgd1vHphdXgOT/RP0M8yW9wPzmTxb1RyeKZElL4PvNcmeYr6aGdg==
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
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 4/6] spi: cadence-xspi: Set bus width flags on device setup
Date: Wed,  9 Dec 2026 18:24:24 +0100
Message-ID: <20261209172426.209444-5-paul.cercueil@bootlin.com>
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

When booting on ACPI, the SPI core won't auto-initialize the mode flags
like it does for OF platforms. The cadence-xspi driver checked the bus
width in the .supports_op() callback, which is not really the right
place to do it, and posed the problem that the .supports_op() callback
was therefore not usable in an atomic context.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v7: New patch
---
 drivers/spi/spi-cadence-xspi.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index 6bd6c46c3bc2..ca7e190f4574 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -772,10 +772,8 @@ static int cdns_xspi_mem_op_execute(struct spi_mem *mem,
 	return ret;
 }
 
-static bool cdns_xspi_supports_op(struct spi_mem *mem,
-				  const struct spi_mem_op *op)
+static int cdns_xspi_setup(struct spi_device *spi)
 {
-	struct spi_device *spi = mem->spi;
 	struct device *dev = &spi->dev;
 	u32 value;
 
@@ -817,10 +815,7 @@ static bool cdns_xspi_supports_op(struct spi_mem *mem,
 		}
 	}
 
-	if (!spi_mem_default_supports_op(mem, op))
-		return false;
-
-	return true;
+	return 0;
 }
 
 static int cdns_xspi_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op *op)
@@ -834,7 +829,6 @@ static int cdns_xspi_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op *
 }
 
 static const struct spi_controller_mem_ops cadence_xspi_mem_ops = {
-	.supports_op = PTR_IF(IS_ENABLED(CONFIG_ACPI), cdns_xspi_supports_op),
 	.exec_op = cdns_xspi_mem_op_execute,
 	.adjust_op_size = cdns_xspi_adjust_mem_op_size,
 };
@@ -1131,7 +1125,6 @@ static int marvell_xspi_sdma_handle(struct cdns_xspi_dev *cdns_xspi)
 }
 
 static const struct spi_controller_mem_ops marvell_xspi_mem_ops = {
-	.supports_op = PTR_IF(IS_ENABLED(CONFIG_ACPI), cdns_xspi_supports_op),
 	.exec_op = marvell_xspi_mem_op_execute,
 	.adjust_op_size = cdns_xspi_adjust_mem_op_size,
 };
@@ -1415,6 +1408,8 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 	host->mode_bits = SPI_3WIRE | SPI_TX_DUAL  | SPI_TX_QUAD  |
 		SPI_RX_DUAL | SPI_RX_QUAD | SPI_TX_OCTAL | SPI_RX_OCTAL |
 		SPI_MODE_0  | SPI_MODE_3;
+	if (has_acpi_companion(dev))
+		host->setup = cdns_xspi_setup;
 
 	cdns_xspi = spi_controller_get_devdata(host);
 	cdns_xspi->driver_data = device_get_match_data(dev);
-- 
2.47.3

