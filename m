Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045076;
	b=NPi3t0dQUGmnYAq2cB4lTcx2ZShSX7FdhwJnXoTtNs+RW6920hYpZpy16Sq0jTKXGSZE
	 iCgKL/C0eW2sNRyIPgdR9D1bbdI7eJpKfwKXU1faRt07zmXoyuhQOVg+OhcJ+valcGaEt
	 l76H8HfgxLlRG44lIG02dv9NxrquvwJYh/uGVkAlbojRb4RPeRNh4W4OofONEoxb/HrTc
	 8WxtJmY5VE5gmsuaNUpHymEEaJu7xvjGasjNp9w5HQ6wyeNWuSMaBsN+hHVkG2DX37mQv
	 mlO8n5nSjVZ8dOLkZ03ST0SQMTfAH5C2HLSBdvXDk/fd3xBMrsm3E3wTeWB3pLORguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045076;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QiVQB7e4qGFPx1+MBj0dkmXgTqLP5m5RDCN+NeYH0ZU=;
	b=Yu/Nn48o8aDPkR+283KQT1q4OdmxmQ0JMQob+Ms6FNbeK7Iy1LTAVgKWQSJ1UzOBf2Pv
	 FfdIcJYbbOZ8jaGTi/4Qod2/XMtNH1cxYenFE9O9ZEDY2jIuytbYINZgI07EXRdC62LUU
	 Tiat5R1RwV/W367+mJScqeOsI59AeqBfXINCATJDg4jXQU0jawC5q9cgmSolzc4sJaGeI
	 xCRG6fyYjEpNUvNSP3dwuGrGHHKzsT1JjusILfm3+cbyeCIqjW3Xvp8Nu2ZwTZADJyrFY
	 vbghzHsM3zZ0K7tKZngGGsFf57WORhM57RlMMoUR8jS6HM9lzPcZHXclbWhomb5Gg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NrMwJnHD;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C5F606A31C;
	Mon, 30 Nov 2026 13:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C5F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NrMwJnHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qi
	VQB7e4qGFPx1+MBj0dkmXgTqLP5m5RDCN+NeYH0ZU=; b=NrMwJnHDXd9+2u7LGn
	dFuiJEvQ+0dp3nmqjowFL34RmKCo5MQGMth6jJbGCOoAXTYf3hTIy+PIzsSZPWGE
	FgmjuEr3vjHbT6YrvYVxV39OUU2IQDRuJ0rH4CqNiEFFXBS54+/7GJVCNP0c2zCU
	VJuvOY79FelimwpDwqQMQEzZU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3v70GeQ1rnaZRLA--.38909S2;
	Mon, 30 Nov 2026 21:24:23 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: ingenic: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:24:20 +0800
Message-ID: <20261130132420.83521-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3v70GeQ1rnaZRLA--.38909S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFWDZrWftrW5Aw4xJw48Xrb_yoWkWrg_Ca
	nYqr17Aa1jgrZFkrnFgF4fZry2q3Z8Wrn7tan8t3s3Z34fZFn2qr4qkFyYgw1UCa15XF1q
	qrnYya1q9r13tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUiSd7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gd9RmsNeQf+xgAA3y

spi-ingenic.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_INGENIC does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ae5f94cc00a7 ("SPI: add Ingenic JZ47xx driver.")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..ab4a401 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -538,6 +538,7 @@ config SPI_IMX
 config SPI_INGENIC
 	tristate "Ingenic SoCs SPI controller"
 	depends on MACH_INGENIC || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  This enables support for the Ingenic SoCs SPI controller.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

