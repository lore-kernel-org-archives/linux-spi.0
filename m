Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045870;
	b=xTieXeBbw+++SJvwFidH1wEb2Ga34W74VvP5M0UkfEBZU3MJTBYk8nu1Q1Foj9SrGzIo
	 Jl92tEAry/5oBzDsl83Ncnpd2/rtlCzxyyboSnYNQqEw7Evx/TLcMLAFCdKTTl92q27za
	 0YgD1yNusDrVbUCm4OtkrJYV7tMm+3yrmeXW559hLYSeGXsKd5UVyui85FbXheLODUrWQ
	 cRkA0MXiRovbYFupFkgPrEZgwv19SWu7myeICojYefLODn7ns6wcnbVPU99F2wMwdKxuT
	 1I3Fm6TrRcp500PC+9FxRHuF5qp7zQMWwhZk1voJhcCm0fU/datgcY2hQW1i1rtt/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j0aX29xX1PQyqZBB71phKjVBS1n6ZhjtnP+Jgb+gi7A=;
	b=KDoqyeTOCe/LW9bE0m4x+LRVSB89PYPsGaauyXXlRoJClGED6Z9+i6p5lUrquRrWTfNh
	 1Ic0bER+t4JnKZ/CcmGNV03oeUqrWC8o7Aa4i2U7TK0ud6PNehNSx3/WOqCGbAijpD3+e
	 bcHSR5LnQgW5B89fKxpfQ4WV2522f2f/Qb1TWGi03xNW55PgECRR92HyMrIzwm7PQHxVh
	 ftsyl3Dzvio+UDr8/x9fdFtL5RkosbEOeTHXqJhOkJX/tlLZwDMXMaSeHrCpE3dK2yixE
	 w+L/1iksPDZuOWd3V5D4opmrUWJbrHkjyR3o9Khtb+jlJOxz/5ibj50FsQorJpdLHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k53aD6ao;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50FB606A335;
	Mon, 30 Nov 2026 13:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k53aD6ao
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=j0
	aX29xX1PQyqZBB71phKjVBS1n6ZhjtnP+Jgb+gi7A=; b=k53aD6ao4032p4DTxB
	Yk52E/dXDZYk3asK7ASFPHEU6nO4tU4WZb00h0Sb4IrHwNBPq4w8oQ1vUU/mUIV0
	daXenGM43hfxuRuvovD1cF03XREeM4QkpxfJIpocnbxZFBojWh6lm/gFoQL6uhGU
	uCWIEX0GTjg8LyDcVisn2rADY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXX8_tew1rHTdrLA--.45525S2;
	Mon, 30 Nov 2026 21:36:46 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: andrew@codeconstruct.com.au,
	avifishman70@gmail.com,
	tmaimon77@gmail.com,
	tali.perry1@gmail.com,
	venture@google.com,
	yuenn@google.com,
	benjaminfair@google.com,
	linux-spi@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: npcm-fiu: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:36:43 +0800
Message-ID: <20261130133643.86108-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wCXX8_tew1rHTdrLA--.45525S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr4DJF18Xr47XFW7KF48Zwb_yoWkuFX_ua
	9Ygr47Jan09rZFkFnFgF4fZryS9as8Wr1xA3Z5K3s3Zw1SvF9agws0kF9Yvw17GayUJF1q
	qwnYy3Wq9r13tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUgdjtUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g44AWsNe+6NNgAA3R

spi-npcm-fiu.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_NPCM_FIU does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ace55c411b11 ("spi: npcm-fiu: add NPCM FIU controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..0e29ce6 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -804,6 +804,7 @@ config SPI_NPCM_FIU
 	tristate "Nuvoton NPCM FLASH Interface Unit"
 	depends on ARCH_NPCM || COMPILE_TEST
 	depends on OF && HAS_IOMEM
+	select REGMAP_MMIO
 	help
 	  This enables support for the Flash Interface Unit SPI controller
 	  in master mode.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

