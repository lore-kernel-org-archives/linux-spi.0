Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042500;
	b=xvENNyWl8+Qn+kocwzJMwOFyiD1BGcOhxo2FwoEaeNsvsoORQ6tIMVPf0NQq8YfMWAYv
	 HKiejgLAdjn8jQSQgFsTLwrR7lpA8ZUjENP9awFviMsa6U9lm7HYtqtRyjsC/GQAc6w9I
	 cYoVbQ8+uQiQiNNA/ZzQ6IX32J2XCCHiTOLyGs7s5IgQoM1c7zfQL68Ne1SJVV7jEceJo
	 +GYQO3Mjw0Cz9NplzEfqfhe0YnAo00L2bzpzFKmw8oQZCSLIlmHnQ2SoO1NBTP3qswBc5
	 8whMUMkQnpbLlBEmOa/zGM7JfYykI+k2rtZLGE5RZe5J263PzdLSu/UgAOrFFqW97Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042500;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0pwznObPtltEvE+YzMCV95MNjU4Iudr302rmWwyZhZ4=;
	b=kAi9F4Y4XgPzEF+f6dwMEk7D/TZxz+GkfhVaCkXQmn0h/EE6iDLa1aENQEvwwSS4p9xW
	 5TAXD2mr7HJlP50QHusbMmCtdJJUifkrLKZoitKEq+3OUqYP4Ha8JVSRwi9NCkdr/zL4A
	 x9ZR8AO6oSpjzWBCuCgdoixm/L2qFgLZ5R87etCpm05Euo5RViZmZsBuQCcftDFZLzwKm
	 v4QbXvLIWq0tXZfbEK9SJGrxs0ESvyxYfekeV+7mp0XLL8FTPzGuObUPCL98rpYR0YDyC
	 FeBh93qPaKsnRNXwaKi4y6jw4TOFeh9Rfqlwuvk3Auj8pp1MH32dlxlmb0qQKOrQ5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoKisHY;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827FC606A31C;
	Mon, 30 Nov 2026 12:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoKisHY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0p
	wznObPtltEvE+YzMCV95MNjU4Iudr302rmWwyZhZ4=; b=EAoKisHYgk/CaKhJz7
	zAbU3XFR1IZpKVSIGXrXaSmFoGk9ZVMJDBBS2RO9HJVnohfErHnbAMQBWKcst0ws
	2oQ4FV6K2fsSMA4rjzh+LumTRc4Fffy3URHRwCl6n1HAdGUsFJWzoV8fsswnBud+
	hurlri1CB51/Ck9RKgAM/RWEs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDXf57Ubg1rhlhyKg--.64918S2;
	Mon, 30 Nov 2026 20:40:52 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: alain.volmat@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Date: Mon, 30 Nov 2026 20:40:50 +0800
Message-ID: <20261130124050.73934-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDXf57Ubg1rhlhyKg--.64918S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZF13ZF1UKryxXF4ktrW7twb_yoWkCFX_ua
	95WF17XF4YkrWDG3WFqr48Zr4S9ayYgr10k398KFySvFy3urWft34v9Fn8Ww1DJa18XF98
	Xr4Fyas0k3WxtjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR3kZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hTut2sNbtRF7wAA3V

The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
a COMPILE_TEST configuration can build the SPI driver without the
genalloc implementation and fail to link.

Select GENERIC_ALLOCATOR from SPI_STM32 so the SRAM-buffer path also
links in supported compile-test configurations.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: d17dd2f1d8a1 ("spi: stm32: use STM32 DMA with STM32 MDMA to enhance DDR use")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..b22eb37 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -1141,6 +1141,7 @@ config SPI_STM32
 	tristate "STMicroelectronics STM32 SPI controller"
 	depends on ARCH_STM32 || COMPILE_TEST
 	select SPI_SLAVE
+	select GENERIC_ALLOCATOR
 	help
 	  SPI driver for STMicroelectronics STM32 SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

