Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045160;
	b=bt9JYYmQnjRDmW4NiNfIIUfFMvIqetwKSsi8mtcTDZ8xBeHXGyXqe113RhvjiGkEreWn
	 yRArDpI8kekkPVgIe/01zmoueyq9PRH01HciBJZe8OFpJelyqgJSFSycLVh1mtbYzd+5w
	 WDlVwNXqQLJNyXPk3bMV9ppnwd1oCl5DTFohF94hglBL6342L3TmIjtmYNkdWgh21uxSK
	 x4I4Lb8CRT/FXLCdPBEWpeQG0Un30aDlLzgKSZ8iGUVndGlvAOg5k6Mq7XycxfwyfDZ0a
	 wkbkOm/qr35DTR5EQ4WlrTaAEOZ/UEqC1/fQgGmXQfUGUxXdobyQ4AWpAFcBlYzJ91w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045160;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qexnKxdXsa6//YuWoeN2PgftPlyMXMCv3PIK4BHsWY8=;
	b=ATavPEBqUP1yNAskr6Hni/thvmUDHaLJBBvbxSuCpfJLwM2uAPluFGKdVql0Wc2mk7IR
	 rCpgcVg15yLprRbeDaiV95G17gMkb9HvaGssMeVE05+w7f4b3oLBKaOaoN2KD1OaLq3Uz
	 bwf4AEnPSrp/x1WcpRzJCMmXIiMrKDcSwv8LCGnWcXm2qlY2bgpxXTQoABfdE+EYs6FnL
	 fA3e8uR+r/1LEzX1oVvyeY0eonngvwaaixKUv4rx3c5Wm/aE35dfU+odaYtpxQ2UCL4Ch
	 bJfOyeN5oseh/PjHZ2hxoUL4WR6ytVsFl3m5t4gqbhJABeQrHcGetqHibTELc5uBycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FyKEbI8p;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A28606A327;
	Mon, 30 Nov 2026 13:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FyKEbI8p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qe
	xnKxdXsa6//YuWoeN2PgftPlyMXMCv3PIK4BHsWY8=; b=FyKEbI8pRsxVRTjaAn
	Yu4DsgcG9ZVqPGy/WWIjSBb9BjjnkpPIBGDMzujt/bfKTLYdiqnhMBzjfZTPb9sA
	pDqPp/IrW++E0Rtu8EdWnUN9W1GIHd8JI1BQ/x8XPu8VXn9t7humpgAH5AZOlhJ2
	YEVDlRvieiOPBTWtNpNTs10g8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3_xtNeQ1rfgBsLQ--.56114S2;
	Mon, 30 Nov 2026 21:25:34 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: chris.packham@alliedtelesis.co.nz,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: realtek-snand: select the MMIO regmap backend
Date: Mon, 30 Nov 2026 21:25:31 +0800
Message-ID: <20261130132531.83759-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3_xtNeQ1rfgBsLQ--.56114S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKF4rAF4DZw47uFWrXr18Krg_yoW8JryrpF
	WSgay8AFn2qayFya17Zay8GFy5ua9aqrW5A3Z7tw4q9FyruFyfua4qqFWfX34UArs7Xry5
	tr90g3Z3t3WUAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRRbyPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g6PWGsNeU4JzQAA3i

spi-realtek-rtl-snand.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_REALTEK_SNAND does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 42d20a6a61b8 ("spi: spi-mem: Add Realtek SPI-NAND controller")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..bc923f5 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -936,7 +936,7 @@ config SPI_PXA2XX_PCI
 config SPI_REALTEK_SNAND
 	tristate "Realtek SPI-NAND Flash Controller"
 	depends on MACH_REALTEK_RTL || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	help
 	  This enables support for the SPI-NAND Flash controller on
 	  Realtek SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

