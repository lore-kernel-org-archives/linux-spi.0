Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376952;
	b=GQw1icCSTT39bn6VoPtGEW2WxOwYpvASsIT2crEzsgdcitrlOoLw7j2xNYiTXE1peQgZ
	 fL7w5AE89hi0rkpbJTZFh3HeZVMYU1yL/hMej9c2Ceb+hGsNzncdrpbuLF4IfFuzjcHjT
	 +jTQkpOe7oHiNc85Q9hSzgJPBUUExX7VEQPcA/yjWXrCgOQfCh5anUet07oX9W/yeuZUl
	 fSMzer5qDVttMOmmZGRdtqpeMmO1eKgu7eJZa/gdrMvD+RmTMhsZbq3cuoeAwkf4iEnLk
	 Gb3AJhPzHGnxa/cOvqwoHUTf0/gVzRPdANFo9+enL4QHdS9YSmra21EfUN2USHmw3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
	b=x8HPwe/ZTgopCqXV2gcc0kRZowB65NtsAvCnREndvPHLAvxIwofqn+aPSTRicYWYyFiJ
	 5fW9KopLZwmrBSGT+BCPg7Z14dZmOGZ2DqrsJMogyM+Xq3fsrAGEpYJAzxtwczDla2oQj
	 j3nQFU0B5Yi1fML5+c0HAIn2G6dwW2eFA76C7wNZLZyEW4QrXw4t6rHMZ1QkPFrd+8MBU
	 wgi/5ymBHT6hrywon3kJMwBHFy9zfqffDO4T+g1S4PdcOR1QOPRSYgSeg7WsHIU4irXiF
	 ioQwdygbM4R5I0jvrNqNT8he7lJgaCqflyiplDGwFU1kct3eMZTYG5cHpG4dz8COzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8e4XMrn;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A079606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 23:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A079606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8e4XMrn
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so847092f8f.0
        for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 15:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376950; x=1797981750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=S8e4XMrnQvQvaJNt708EDS5SpjNNwFeiEFsZ3FvjZhq2X5qMPwSrLYm5FoYy4Eez+H
         GkRJqjUMVRAPCEdnd77vEfiSpjTIiS1+SYkCSSXCJNvpil57P30DQ5brltAwKbPAXxNp
         46SHDyXhqmIWW88Sj450ma0FBZnMY44F8CUUcWy0tyNWibUTGnjW8KA7RP0raOTs6Y4j
         FpCvNU4RyQTa84640QYyhbt4Fo0TSwjm8jj9tbSyfMRIrMRvKYTXEtvuob2NzRCnPXKQ
         DsUynjuHCE4AHEDRJuOWMUpvljKSahHuTnwkwBhpshyGAt18+v/58ENn8jVVALGQtesE
         tEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376950; x=1797981750;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=vcFy0jWJ6rgKBzSQbFEOK8N1iiEu6l4RByWYv5zmUFMJFEkMSpD0PgssdMLlHtby1V
         nPF5+r/hzJqcpeE76+lHzO3O8Fa0OSwVg1ONki3HJpNVnOEi4nqL5h1ceNTw0Y+0ogje
         Hieek+1p3yZNmo5yBHXkTXTDaGXLfoOdTHn6xCZRI9h8ddXIibZVVAndBdIKZDLs3ZbT
         ZukgLYRqOSZfdzLkqreAUix8XpkviPHUL/Op7D9LNhoTR/S1x67BLeUEsvPXamFns+9v
         DJsU2MiGwBkayESWTQw7kMsxcu/K8y8XxhDw8r8fbww+Ub67qM3nFxJTcO6jqsO7Skmw
         eVcw==
X-Forwarded-Encrypted: i=1; AL+hErFaWCcCZ0YF94PZRXl6f+hpdQMJjppmYZZzfflC0ZszE6o/m9jRdA0dvJfyomG9eF9xVAh1SaBYSVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBtRAhO3Btv7B3OCVE2vb+aXY0zxcI0OSMEqAblguECttzjnaM
	3ZLW1D4RaZnVYsq72B+cGGPKBaWS29Ss/cNIWduJ5h6MHY0ZvdnlmVBF
X-Gm-Gg: AZFdTZfqYqJ2kXZkBSRWpCw09aIMNm6S6jr83gTZdtJC5TsPXDiVzD8EzeDBbJGOHTs
	avtgE3WWw7/N+5yqWz8lrrXV+Iya6K9wYApYvibpySTD33mz+qu6NR4TSYylJEkt6Wv5NI1uKy5
	5SF021xGJ2+8ly36GLiqFJ4Lz2UiGMmepC4MCEIROYUwdQYVhJcRCHinG54Cb6pXI+6dyieU+mR
	0iuBRdRKzTufFzKTQwrCRWNHAavlcG/0HtoVN9CerekegO6ZD5TJ7M0le29SM2NCmz2Ifg7BVp+
	BwxiMB+seAp1+G4rR0S1bI47s0BpJKRyYUTRawgWZsAoJ98UmXlfc0TilkvPWQDl4742GzSNB/B
	EifgPOEAcjwC/5dQfgP7TOYAq3CHbL8vNdicA1/Ke5nkoHwqipTXCEc/nXUSuLT7bJf1EDhFLeF
	OiaVcgsc+ZIdh+KC7odj7rKucQ3gaMr+d0nYIvcVrjPUGJXHGEs2REbsUpKIUeEmoKisnCZenxc
	+X90md+P9IDkG2992h3Q6MZvwvlv9ssqTYMYWiEoUdarn+8H+eZVJWe3Q+AaX0eqL7MXZGd6xCe
	v/PCu8iLpYMDPfc2kX5OHAZuoXICl5epBjFf+Znj2TZtp+lrNy8Q0juNBSjGj/iEyzy+3f36Uoh
	OUxH6hhx4L0jEIpFEDutaHmARJkWSXwpsVfQUjeqFioZ1RixwdbWB8EhBeNFj2Z7+PLqVJZoXOo
	YvKKJOLKiBRceO29v8pJCqQ4ug
X-Received: by 2002:a05:6000:1445:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4ea7ad5e69amr745351f8f.3.1797376950488;
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm1559812f8f.39.2026.12.15.15.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
Date: Wed, 16 Dec 2026 00:22:27 +0100
Message-ID: <20261215232227.2415847-1-christophm30@gmail.com>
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

Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it is
loaded first and gets added to the initramfs, too.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: no PIO
message any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..f58c67b8d047 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,4 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
+MODULE_SOFTDEP("pre: dw_dmac idma64");

base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.56.1

