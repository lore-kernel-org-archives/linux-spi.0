Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536524;
	b=m6vPv0JBX1liKMnpXWIAwWttHciQh9R/AjD6iUsHWES/GvfPNeV4Fa/VqhqgIYbx/YO0
	 GBuPdvrm2tmFQm9qlpb4M2AC5Tu1ucfvyUt7pYZyNJrW6oIZA0biuYZUoHNrg9/wmLdE9
	 OmNEHDm6wV3EUeOpfSgBLRo5iyTqv7epc3vRwWan9m5KDSOEdyceNaNnIEAe700vXC6VD
	 hfCDeOaTbZJsfFRbJQlvor0vqtyz/gg44UZeB1LUnjgNcHT+hvo7fh48p3sfspTT7cE/7
	 FP9QdmF7tOJ8X/DjZPF7PCsMMT17CKyQueWZf6yTHtgT9pZV4TXh9aDpyVE9FCl2bAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
	b=XnVbxIC5HAcrk6qsWhT4RYPlr3BulafixnE9lqFDnAutwMW+GIFLYp4Gm615wUMCuiK3
	 wzFvzqYOEGRhl2kgLhXK8GGrAsYHQbzpaiOmjK5IBFj6A+TwK4Yl4upgSY5MdVJnxgc+1
	 tmMNdoY4HkknUd55zF+mgjD+E3cjmUGP+4Pm0512869oBrkXn5zo6q3IbLBc/L1MKYZ/t
	 /LWLKFxHYdYNjSr54O1eWcQP2ZZWHQ+U1ALlbHh92Em41Y1Puf5D0pQaZ37Jl41rfoZ4v
	 XYOt7SKsbnoGjOLtc9uBv3+/Swyn7uw0QTaluoHIE5A4k0J3a2KTcxwokgL3zFwWWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lq3G5S8U;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18B6606A32D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 19:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lq3G5S8U
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso862328f8f.1
        for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 11:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536522; x=1798141322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=Lq3G5S8U9W4kAU71XjZGOG9VGDw6oXk5X61TC8wrxIa7TDX8R82TJcw3G/TG8kMhN0
         KTTwPQcnq7lnDh6LAMTYSx81zJVk450p5R0w15zUTRle6zfAquoSaZQP5lihVDHoYUbA
         iMQKInhcbCgGlBZBsiCpNDjxqJvjEM6zupRXkg3xbArTrxwwD//lv62ANFLBa+UqVoiy
         CGZuXR6qAb/xKo2imlHpAyxMWOAyGlSmMfnxd92CPlzdDMa8P4XgGqI28qKENjPite+S
         HGt98+26Xqbd7AMYf8AddzwWkA74ZxJt3fbUOGMxP1aE8guP0xZTxpeKKeddtc5Hp5P3
         F5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536522; x=1798141322;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=bn8g62F5WbRV6aXLXG3Lpst3Y1wTq9B2EL4WZLwkOUf/Rt5hZg2/BW9bT1xQxSceDA
         K08/TBHJ2v4cgJKwnw5i9e8PqmZGNXqeiqAccQljmuDNI7rnU69GG5Ecwz0oV0J00NPJ
         r7fedP1+35Hmkw4FPUR48aG05olSICO6fRwTNUHJkqjBtfBCGppxZwXIsf/L8t2Scr6i
         1OsKkgzeP2PH1CF6qqiiKvI2FxJWynWLwoV62LtXiGwJJnbfxqur47UJwHXwg04hw6pS
         wQlY36FD/8xNiD9/4pBxVmZiPMs7YIt0fLTEhzkOSro/9ggCtjzIlsPMiEdqxiWZV6tp
         k5kw==
X-Forwarded-Encrypted: i=1; AL+hErH3XLTt942QmIesV5WPFl/g5NLIVgvU+gpnT+wAK+2cD9HQc7MDM6s/7mbrp0p/Ded4x9HSAmTD2NE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGurQgr0/3iEQFetHl4Kt38NMpoQ+sRxGSiMszm/jdoMP3IDE1W
	Wj0inWnqTdNWxcEilH0uGtrz1K6SWdhYx7tYnzSeqBpHYLXCzdQTkU6E
X-Gm-Gg: AZFdTZcuE9SGE7B+BEuvNt/oseyoI6K8tM6nvOsURdyC43iXDbWRDCbmN/aZrPG15w7
	zztmyAsvOH4hzrPr8Bockv4N6ciM0iY6dnyBB10FPxsqpPWkRD8ePls3F4zQIjJH/Gs6g/l78lh
	tpS6325Xm9U6l5d1vg3M7zWyBsSNuXW9F8PDS/FEg3yn4XPg5vOR7atmZz/EkPJNLV7Lelk3cZS
	79qVb2UAGKQEpcDoPW5NVZRGHuwwIn7kvlIwsjGQDZCxDqKTo24BXqQPloyGD/3LbZL7aUgLgR2
	DHJBKt0jowpGebraNig5kaiq8ivLoWZrrnTLM48ANa1FB4r7oQau0vOjP6VPEwOiTeBtg9aLzbF
	2oqM9fQ2mG0/qNih0/3lPiYbjJdKFUDiKNh8Ux3vb+hi4mlQj3QwAys+Zf5a3yGEiIdKU+m8i49
	+kKpi3XFXD7aoIh2k0dNjLcvLs02OUsd0DFmqzkOFWNTF5BvMPA8H30ka4m9bKvoJXosPfyHSJi
	5hZDf7JHiN9Qh5AuB3vt12isqv5VifyLDGC+8vFaFzCJc1CcoMi0dUMRufYxfk3kY8qCFMJX7M/
	gJLwl8R8S0c9iVXVWjAw60UGW6NQYcdIgsYx+hgyLM8adKNQ/C0DIBfpErZs6fSc+lGnpnkyM5L
	0KZpsG5LNlMFOqyFbUd8ivvgrtLYgWTazUAfk5LwqmsGC8hQWYZi9VUwaLfYMvCJN2oYN7LT9yN
	1TJ60ww8mYEJV9rquxMTBfKJWbMEATY/7iel9SpihKWA5AOw==
X-Received: by 2002:a05:6000:4201:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ec1f679f74mr4763969f8f.55.1797536521930;
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm16226305f8f.19.2026.12.17.11.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2] spi: pxa2xx: Load idma64 before the controller drivers
Date: Thu, 17 Dec 2026 20:41:57 +0100
Message-ID: <20261217194157.10786-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Intel LPSS, the DMA channels of the SPI controller come from idma64.
If both drivers are modules, spi-pxa2xx-platform may probe the controller
before idma64 is loaded. As it requests the DMA channels only when it
probes, the controller then stays in PIO mode:

  pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO

This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
idma64 about three seconds later from the root file system.

In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.

The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
mode: it drops the end of a reply that is read with pauses or at less
than about 4 MHz.

intel-lpss has a soft dependency on idma64, but this has no effect if
intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
with an LPSS SPI controller are probably affected, too.

Add idma64 to the soft dependencies, so that it is loaded first and gets
added to the initramfs, too. Move them from spi-pxa2xx-platform to the
core module, so that they also apply to the PCI driver.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

v1: https://lore.kernel.org/r/20261215232227.2415847-1-christophm30@gmail.com/

Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: idma64 is in
the initramfs now, the controller probes with DMA, there is no PIO message
any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 1 -
 drivers/spi/spi-pxa2xx.c          | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..b8aef1cd50ab 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,3 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index 6291d7c2e06f..568cb0cb5275 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -1537,3 +1537,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac idma64");
-- 
2.56.1

