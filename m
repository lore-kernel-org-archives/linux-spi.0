Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429788;
	b=g36/YyynOyn5YMixk4/5mBFSwio16jSrMGIotZfmxFxJwQWtbDm5qylvnFf/EpIxT7um
	 irS4SvZ6Zl6CHrxT8JdeMgRdUNth1/5dS12L1lf442yPNkgH48Y8Wyi6iKqHEqP3NbpdY
	 DIL8oK1tUTe0hQw3q5VM1mJywh5KHwCWPFUirurxNGN2KSVmWZ69aa7/ea+pE4cGydFAF
	 j5umNRNknOKlq0uYPvsvJ2CI70cN665Q0YmWD4XzqmZLPa4hcCN57xwEf28A016oeXUm+
	 oOkLUAWcFy5/P0gytY3UOHMTYIju+2pNTtfLlLhIdsfCbsJdfg4Jx9xo2v/4sRUq60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429788;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=g9NiZBmUxrbq3k0h03WaziOykhFK31cZyeQSVEKwpyM=;
	b=ajcFhhtykSmtsImoB5428mRANkl+lQYJripn8mWZNZMyAVXC7YdifHhtYSW39nV53r6S
	 pYmV4n8RiWSIj5CK1/tEU9flvqxBKYPBACfopZlJ4FzYxy50N2TWyaLD0PUkCZt+thBov
	 7OQFUKvlgJdUBLL3drvdX1YBKPEx07/25mtUoLbmUVNJNYkHSuHokeR3Iwqm/xGl8c7Oo
	 PGyyoilk04SWmRH9a/C6zLUlXsp7a2WrQYFt4qzSfhCzVGE5wsx/upg0gX9dW6Hajt9Qh
	 rGgSk+i70eWPmbhQbH0nKAtpl2y8MEAzVaW7OliSnKH0Sx4WGRgLPSP/rJfaK2VNiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vSsMub4S;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF44606A32F;
	Wed, 16 Dec 2026 14:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vSsMub4S
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B2D351A1ADC;
	Wed, 16 Dec 2026 14:03:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 819C760887;
	Wed, 16 Dec 2026 14:03:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38165103C11F1;
	Wed, 16 Dec 2026 15:03:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429785; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=g9NiZBmUxrbq3k0h03WaziOykhFK31cZyeQSVEKwpyM=;
	b=vSsMub4S20sE1b1wuKzv2OPG4uz+XXC4TmPTsGIXTN+DhTNdcDhitU6enObqV0KjhvZ9aY
	QRRVSBA1dt8b9ukOtElcDruxZgtB2TpREU8x70DS9g6WrJo/wtj8oISU/yNVUvx+86Bl67
	ooo4dWiQ+1qW+Rvhh7DjLBgbg8dcEoaf4FbABTW/m43yc97joiYMddJ2L8xAaQmPMKssKx
	odjgmwK1MH4Jyyy+Tj5OBEFTbRQ5h0bfNcyiZOWoinYO1WuXOO5jFUmcJ83M3ZLHYIqNLT
	AI4wc4aRlabI69+3QWtyM9BeUZ5RXGr6Yx1sB2hbnvh6P+XUToHYZTXGrmBLoQ==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:25 +0100
Subject: [PATCH 5/5] spi: atcspi200: add Metanoia MT2824 support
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-mt2824-spi-v1-5-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
In-Reply-To: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
To: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The Metanoia MT2824 integrates the Andes ATCSPI200 controller. Match
its dedicated compatible in addition to andestech,ae350-spi. The MT2824
uses a standalone compatible string, without the ae350 fallback, since
this particular integration requires two clocks.

Allow the driver to be built for ARCH_METANOIA.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/spi/Kconfig         | 2 +-
 drivers/spi/spi-atcspi200.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 214850702a1e..97eaac329ced 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -152,7 +152,7 @@ config SPI_ARMADA_3700
 
 config SPI_ATCSPI200
 	tristate "Andes ATCSPI200 SPI controller"
-	depends on ARCH_ANDES || COMPILE_TEST
+	depends on ARCH_ANDES || ARCH_METANOIA || COMPILE_TEST
 	select REGMAP_MMIO
 	help
 	  SPI driver for Andes ATCSPI200 SPI controller.
diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
index e2a6435b555e..3b200fceed18 100644
--- a/drivers/spi/spi-atcspi200.c
+++ b/drivers/spi/spi-atcspi200.c
@@ -886,6 +886,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(atcspi_pm_ops, atcspi_suspend, atcspi_resume);
 
 static const struct of_device_id atcspi_of_match[] = {
 	{ .compatible = "andestech,ae350-spi", },
+	{ .compatible = "metanoia,mt2824-spi", },
 	{ /* sentinel */ }
 };
 

-- 
2.56.1

