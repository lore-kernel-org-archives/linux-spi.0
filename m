Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045028;
	b=FmIIG95BPq8827bcqWuNjvALQjQTc+YhAXu7zX7uqPEbgHH8P1VtwsFxjh8sqo+wZ5tR
	 JvNmS9ua1D24kk9mmgANNaPU3kM+cbsM6yVqZt0BHHU9vjNn4RFocXSvrUmlKXrR8KuQ3
	 AoJ2+uxGDTEr2HIxXcS3aQEGkuhy0rUedzVEpKrig8YGYpCBZY9ncT7CT0ZHg2UQKl8Kd
	 8Xp+4DGYA/3R1SyrHaeV4jvEY7r/eyOlinghoARlVnBxos8ijgeNX57qdZfehNq5EA0lj
	 S6WKwTY+Ez7yNBJ4Qb+4UQFFlfSYJCR5Fq+k3LgBHhzl3JM5xtLknbeKb/P9NM1hORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045028;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2G3u3q5F/p3S8ZfWu3n1Tk2Ad6xgSmbTMAbMgQfjPb0=;
	b=cYPKCLVxb1IcE2PpUcOovqMI4VuhLXvbpUtnwaLCbf6U3aW99dAeoCBdPprWlf41hXvN
	 gc30BSb2k7AO9t/IBWGfoDZmeCEk5dgZkl2zmHCYmEoHQ27avW5pE2FAj6FskeJR+jF96
	 LQqEudKxajldHVCukeK4k1sJJHL/eq1vkGHWv+05k329uukByMVsoQAsb9mlERmvtyrbx
	 ReNwxIqJ/GnLQIioZe+E12Ort6BJW/paoLsOkaRFVUHzg+YsEwhdQFn/90lfJq+VYDUi/
	 qn0T4q8Uo9CF6dTM0bw/BCYWD5bBVEjtZ6MIDF+FypdwBH0mjDHYlNpMQvbsnhtXlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Pm0tK52/";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D78B606A32A;
	Mon, 30 Nov 2026 13:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D78B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pm0tK52/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2G
	3u3q5F/p3S8ZfWu3n1Tk2Ad6xgSmbTMAbMgQfjPb0=; b=Pm0tK52/bqfkd/L2Z2
	ogDxRxOiC3U0qtiCsNA1XfrmR67AWq2iVhhI+jjjBTBpIWUJHh8agFDbMUaPCRVS
	DLs6UetoxMP5fMslppeJWdh6vVfX/k2255+rLeXZHAz+VyYRyxSpVdZj77zlM1ye
	IJ6q4r2LVluNL023KrURiIRV0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDn78XJeA1rAm4mLg--.35589S2;
	Mon, 30 Nov 2026 21:23:22 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: cl634@andestech.com,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: atcspi200: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:23:20 +0800
Message-ID: <20261130132320.83331-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDn78XJeA1rAm4mLg--.35589S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4ftFy7Jr4Utr45KF48JFb_yoW8Jr1xpF
	WSgFW8CF1xJ3yYya12ya48CFyUCa9FvrW5Jwn7tw1agF9I9FW7CayqqF42qasrXFs3Jry2
	y3yDK3WktayUA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRRbyPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gpuN2sNeMr1aAAA30

spi-atcspi200.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_ATCSPI200 does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 34e3815ea459 ("spi: atcspi200: Add ATCSPI200 SPI controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..2148507 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

