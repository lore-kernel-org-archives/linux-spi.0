Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760613;
	b=uA7PZ1e2NCJucdudWX2UL4qk/Sx5CRVeWgw8ZF0tyKkWJKNqWFhAZ8Wh9gJZ4QEq6kIx
	 MR2u9pKkLovGvXBiCn9zAugwa/wuwwKYMa3Ws79KJwKY/eR7h9SOi4Bwfqn4NLGgyO/VJ
	 hI8QvWutVk75BU/CV5ytsvn0xxLXsvdcXD0UKU2WTiToOaz4/Edin+igy31UUZto9N4Ft
	 QtwI+Mjrf0qvO3neIpe61zV/OnjVEf982PpEwKLJd/2hAmnbw8hkEV0Hzng5EdSLnFw1R
	 Nz0gv/oxN5d+1wdYPviyB4X8jdk6t8o17nJ7PlcQb+ybEEw9jwbA8O/2MeQq35/PJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
	b=C7NckBRgPOUdj6Kc/nlNBYf4WALwDDaIHwo6QjwAy3VSQTPaBN4XfKRAqEch7n6SHaV5
	 QeCH46qYwMxzcCbSkoWOInQXpUQC0wpFZ21j02iXvSo5f4Cyd1HPK98yRBmeXecQey7tc
	 GIdnaGbMAjlC4dGGp3Xzo+77QV/XgIha0YH7wuSSOycttqeu+U/ZqIgouaECyJOhBpiry
	 4unHf8REJeigYVT4OpA2aRMR60h2x4qTir1T84Ew1QYCltwxz6WybtIvUG12iT69/O30K
	 m03yJm1TkwmvWm96cJCRhZAgprNuhoBH3S2wqPHOZWRBXtBtVM7EsrQFna7mZVKJBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQVs23bo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C718606A31A
	for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 09:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C718606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQVs23bo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so13571535e9.1
        for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 01:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797760611; x=1798365411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=GQVs23boaPwSPG7ub5M/SLYoFi2Zz6zP740njXm04QfhKGGsXxTyTc1KhqB8ddxCO4
         g0C2U2ujazVhRj5rL6FRIMrFmhkEOyG3KXwY6N3yaGdiiWRyZ1Dj3Fic9rNFgFu2jCoG
         4GgM1eYOMYsWn/+U/L6QOV9PbmiLjg//hoEsQd596ma52PLwAdbyhMPwyF0Q9zCUDkSE
         xTxU7/3DRpgMUjH4EJwCTpmLAadD4XaPCft789hT1YDpN8KA767Y1b/FRLoNr0rJhyHv
         LzOiCvq9BSxABPvFsEWaIrr6DRgjQUBABvLA3UDmi3mGoGKtkZEcwuQLUnvLh6IMXNhn
         gHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760611; x=1798365411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=H/baSZVECj/71jePjATrFZAvOhvAVGr1U0f2xsRKirdZI94dZJ/xBkkBXEX2KYxHyp
         FRb6eCMVTWRTP9cINjTXh/w5+ZjXfCdvJYyXktRZ/lKGZD+mdnytoL0SSzl4sZxfqn5e
         JCykgXjcLMdNxV0YAWel1bz+gOegFK6tY2SrwRIgR4HsZpI2NdjqBh6OTPMzlbZYHSY+
         JmHMF+6XDBlfH+ygJsf6HRxRpcOHUN3kZssd/xZqV82LKtkB5T6lpba+6mN9Nz1SrTAy
         R5X3JKdPm/mvOCSUvZS62jBvbFJ8xJ8PVaIKr/L/MR+mKbe9zcE62NWZ25ypHwLooJHf
         HbOA==
X-Forwarded-Encrypted: i=1; AL+hErHjJCzDmxVI/RrNr2kO0cKKbpMZMl4833NZeR6TuaWIqHiy/qex1DElNqA0o1K63BvtkOHKJNwdiZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmz9oe038jol+NJi/S8UOdGd1LvhWElNvDG5x0wxXOFmjEXEHJ
	5LOoH3HGCfW1xNsPUUkUdVOHImcO9YvAmi6SLp0JSnT1T5jTM1ATQbeu
X-Gm-Gg: AZFdTZfMDXlskcOdlge+N8Iu2ndPGQbWed02aHbDf43SyBZStdOG8zz8Xvtp8nYpInB
	xShY/RvLZytfQQHTS5nw2ncK2FqBjTvLm2E1uHOAQER44PoxvwRucfi6m3SOB3LIwspEADniCy9
	mUa34MrwuI1WnKjIvdSq7e0MYT5APs5bKBJrRA40gNwOSlg+7FdR3ESqgtCEHzADW/Oomf83uwC
	Oz4m5ekb39toYAHt5UytjnNZR+dXzpmFLkSuxLd1AX+MYF0WreiXeirAIxjtL9F34RF/uqRojYy
	EDSRLMiCsVYuMzhA37QoTzip2qTFGatOBVDF7NcilwFCGz+GUQMa8a/ktXHZz2HUowUMVFK7UzJ
	hU/ereus8fUM5aG4/2h4AQyC+dK7lXGRYzZHiNfzrEp1SIFpSC+Q/wneyBYm+EvfqYXelRCiK8N
	Zbk2vG1siQUzCOm2WfxwDnLKhFudKoenSToUG5f1cbElmXB38p+UwrSBVTxBdB8sOvUWyIbc8YN
	5ZMT7rLl9cDiOFzC58dUnqLmUUqbU8sITs98kDmtb4noqNUjztNCI650uq/99S2WGY9ppcYo6aq
	ZL4E840+dacRUpyTG3ekPXHN5slPWgpal5oRFKcNWEKaBl5XAzeweCu/AUuTAktFtdS06lLNBlz
	SswFQCWwqOI4/IQIw92kziW5X6bPK25fbF/T2+xxVMzYhQIHCu1L8mLEkDdIjlYc7bqjnHpSdGk
	0D+UCUAQNb6PAYniM7FoJnOPl6Nw7q9pOqVb9/Nex7NYxpT75LBGk0bEIV7gRgtedrJmo=
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr16520895e9.3.1797760611224;
        Sun, 20 Dec 2026 01:56:51 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm127329315e9.13.2026.12.20.01.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:56:50 -0800 (PST)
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
Subject: [PATCH v3] spi: pxa2xx: Load idma64 before the controller drivers
Date: Sun, 20 Dec 2026 10:56:47 +0100
Message-ID: <20261220095647.660606-1-christophm30@gmail.com>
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

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v3:
- Use LPSS_IDMA64_DRIVER_NAME for the name of the module (Andy)
- Drop the Suggested-by tag (Andy)

Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

v2: https://lore.kernel.org/r/20261217194157.10786-1-christophm30@gmail.com/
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
 drivers/spi/spi-pxa2xx.c          | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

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
index 6291d7c2e06f..3dea8ce87b08 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -10,6 +10,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/dma/idma64.h>
 #include <linux/dmaengine.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -1537,3 +1538,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac " LPSS_IDMA64_DRIVER_NAME);
-- 
2.56.1

