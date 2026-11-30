Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044973;
	b=OpMNM/ujvzaSHJrrdIiHOxRq4VbYxktFVgoyIII9zjPiG2T1j3OmJ+lrHMzH/dvYzS/E
	 YauDYGs8nk7bz9pySZLIr5O03rAWPEbJ5sA/jGyTnBRuJEBePzv75Et5NjXdLfoUzPmBh
	 851aIXApquzz7EHabo6a3iQSOahV0Ze3neI69pV4ROl6YWMRzJynRQUWdkfrukaUXw2+b
	 fHgio73ASQbhfZfPif2fM/qXlfraYMeN8pasaiOP5+5zFduT/s7shp3er25S1w3KVl7LQ
	 Iw2K6oeKf+cozXrulerGaVKi4tiB4Z6J96U9tcUK7diveaUv9KE9H+pmx2OW15Pc7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044973;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AXTcwDj085Ukq94K3f6SXRapAWlpiWz7+nS6L+K9ODU=;
	b=Na543f7KJYpbxuzr8C7YI4c5zRqTWdC6xZPwV74SA7n+B5w017TLX3g9t4wa8eEBmkXO
	 tQQ9sf4jnL3awEk7FMfzXXsXt/LIQKJSjR6dqO+3lks4wLTDhcVMr/9O8TpnguiVKDHw4
	 XVoNgRl7UKxfRbKzulFrkE8KBxtJkuRT6IW9i4TdvHVYQ2GHrYQlWTGLLENlmcuKCU9OC
	 IOMHbL35xpcWUd/TjNr1EOcq22fCkhRFL8esSaKhWBeJKXTPr7eDy5DHAkuuIRXuJoUbF
	 mu3/Nub6vZfhhZir6c+LShWS5fjhAnVSJMfKJ6pDRkgYj3Fr78mTYJTEIIQZJ5wP+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NVIGg6VF;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC64606A325;
	Mon, 30 Nov 2026 13:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NVIGg6VF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AX
	TcwDj085Ukq94K3f6SXRapAWlpiWz7+nS6L+K9ODU=; b=NVIGg6VFPv05LsSci0
	xWCCt2nLY4qDRLeMIk57EJJGRCnAY3w7rAhkdp5T3ahuBTN63gJJTSQUUTQbs8yq
	vslMSbZMWFgLoyaYA/Std1JJagWLCGp6jzyMZ0GOej3Sgv8PCof+FfcTLx/7VqGb
	c21cQY9cplrEhaLtg8O3x2+l8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHpCGJeA1rLpaZLQ--.55325S2;
	Mon, 30 Nov 2026 21:22:18 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: sunny.luo@amlogic.com,
	xianwei.zhao@amlogic.com,
	linux-spi@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: amlogic-spisg: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:22:16 +0800
Message-ID: <20261130132216.83127-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDHpCGJeA1rLpaZLQ--.55325S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DCr18uryfCF4fXw18Xwb_yoW8Jr43pF
	Zagay8AF1xt3yFyF4xZ3y8uFy5u39agrWUAr1ktwsI9as8uFy7ua4Fqa12qay3AFs7Jry3
	t34j93ZrtayUZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRmZX5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gpeJ2sNeIrr+QAA3b

spi-amlogic-spisg.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_AMLOGIC_SPISG does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: cef9991e04ae ("spi: Add Amlogic SPISG driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..5ba5452 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -120,6 +120,7 @@ config SPI_AMLOGIC_SPISG
 	tristate "Amlogic SPISG controller"
 	depends on COMMON_CLK
 	depends on ARCH_MESON || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  This enables master mode support for the SPISG (SPI scatter-gather
 	  communication controller), which is available on platforms such as

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

