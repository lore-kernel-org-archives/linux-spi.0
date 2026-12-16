Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429783;
	b=0rtLuW1elY7IQKaywDj7KuDfc/lkyrEFbsHACHJWvRQZkbJ26bPNOddRGiySMoOxj4Ts
	 EpsNBzYekns1XTSkWG6ajJekJBnKUKOC7CvLN/5xaH6AsbUA1YBex2wvP9ED/B+VgOK50
	 YgPxzD+sCsvw1qGwsBvgfy8LX+d2SPnDZfza+kcU+WHYBowFLnIQTxstrd+p9cB3RusBx
	 JpoZAE7/5QLK88p9zq+4Ufb2Qgh5Z3+sqSlDlwE5XQTUPSI1+ZI1+25O2xMQTlaAYHsPM
	 4MuG3o+cOROrZJDdmKGnEFl7UPySMbvASC7BPd7T1Gm4qjCDeWZDzLq75BU/wBdt8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429783;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UY4lmuSmc0VXxU1+ndnkUtrqIRAm4wXfSUGUn1uOnjo=;
	b=Z10JWFHMUX3QWif4Pwl+7g8aVYJdtIpcGZxI8+rlDF68rXJs3wf4KRwtKtEQPT4w0W2m
	 XjNy7k3deyJN/sLC6wh+acDsRCCMwVOAGWVfXPjTRbvpEVaBS0vAxCjB/3JnfFWsZ2SRp
	 Q17Hf6KGMOLi75SyxuQHMDiDjjFpIc9cE7nZKylCO2vxU69F96GGB0mdUyNzpeu7sP7BL
	 kpJVB0oYGgEZpziZiOM5+MelsKiqz2qxSpYus20wUGpw22jCtFmowegO/Brrlaq+hCoTa
	 AKDL6KV0AcvXrr9GGDf7wqJ4UiaZ0XRHfE4XzR46IaA0OgB7Ma3YWkc6Qzx9uf0BRaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VBEEUpio;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE330606A321
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 14:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE330606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VBEEUpio
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 96D151A1ADF;
	Wed, 16 Dec 2026 14:03:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64D8060887;
	Wed, 16 Dec 2026 14:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85F01103C144E;
	Wed, 16 Dec 2026 15:02:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429775; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UY4lmuSmc0VXxU1+ndnkUtrqIRAm4wXfSUGUn1uOnjo=;
	b=VBEEUpionGP/hHtLFfd/f4L1AJv5UOh9tpioIMN3kUxvru9icx711y/YxVHW5rqSBw5TW5
	HcYnaFwM83y1P+SVeBdUlTNeb+kpKKYcFsNFZVnQLl9knh2Fs80Rdz/MYFtkH96u28fZOl
	11W0ZeCupnSFTeXPa3vRpz1IG9cYCPA40t91q/nkKMV4DrtsjIKTFij+Y7NIjtBaoricup
	m9pe0I/2A+CtoknYZuDEcY3UgA6JwjB9A9m0aSgiH9m/+JOOyfERk/bFWNdY56Scj2D5tN
	V3A8/PnGoGcAGpbTWXBmiZxcnV5zHelAJmbYDINlOWhQ7LDho6chOFW4p73ctw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:22 +0100
Subject: [PATCH 2/5] spi: atcspi200: add missing REGMAP_MMIO dependency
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
Message-Id: <20261216-mt2824-spi-v1-2-f588a5bd1082@bootlin.com>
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

The atcspi200 driver uses regmap mmio functions, so it must select
REGMAP_MMIO to avoid a build error:

  drivers/spi/spi-atcspi200.c:490:23: error: implicit declaration of function 'devm_regmap_init_mmio'

Fixes: 34e3815ea459 ("spi: atcspi200: Add ATCSPI200 SPI controller driver")
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5886d3..214850702a1e 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -153,6 +153,7 @@ config SPI_ARMADA_3700
 config SPI_ATCSPI200
 	tristate "Andes ATCSPI200 SPI controller"
 	depends on ARCH_ANDES || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  SPI driver for Andes ATCSPI200 SPI controller.
 	  ATCSPI200 controller supports DMA and PIO modes. When DMA

-- 
2.56.1

