Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089459;
	b=EJrGqPAP47LadsHUzJdLVICmsAwi37sYNp1jyqzSB+IMiBYSSBO2KmktsSgVnuH3Wpyl
	 QyHZxmKl180tkBpLz7jTrAqbEoA3kZe+3j6hZV3Hn2797iTrj8KUfCG5QaIVwbuzQIvm8
	 aIOGGGvJIbNKE9EfhRP8mFFRAETukT9UCvWKVOl0ZDCV7DNdIBmneTYgReTEg0HOOK6HV
	 CCgW+CROyHCy/05PA1zlGo8p9Wac0scoBhJxHJDUcqshJqeVwVN+O+v8LU83RdZn3MxCt
	 pNyyEF23xNw6wJGGAg5YpexVJ7wPDiJzBYTa/Pd1cjacM/J+V9fMWz19YIQWnaEavUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
	b=CxWzY4C8vw+5+/6nGbe5OmYfkKM2tToqfzMifOG9csHFy7Dh9tcS8s7E/egg4//wUDIB
	 VOKHszXIX79fEJciz9Jvmaf5GO/p9CIbwE4sUV9VMtnf8mqFLNiFmWGR29ca8jxQooRiD
	 oC5C6ujJeH12y87bPVm3Xj/2MiF6olUsqwr00L2kJZoYxLm5GC0BxLHrp4ki0LymVW2Ex
	 +BkgPnnlcW+wRsAvb+8k5q/58TL9p1LjzsDF0R8c4E1h7EbrXW6N8i/OdrW8UqlnMMF1h
	 hFkwvKjzzl2OH696VPh6N/+Y7rgs9S8/npKrHxy9l3+AyngMwkVHJGIPoGvBC0b0pgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=k-tech.co.jp;
	spf=pass smtp.mailfrom=k-tech.co.jp;
	dkim=pass header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=ivBAGEOJ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5E1606A680
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 05:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5E1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=ivBAGEOJ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b961so164325c88.0
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 21:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798089457; x=1798694257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=ivBAGEOJaVBeOFEMe2fsjor7Aua5M0h6AQzvsMJDdFIkkTkheT6x8FIzGDaBpBfxdG
         VW+7HfkIhKFvEG5EtkbgN8GxD5G39AO6cDDUFU/wwPSMVuSfcNKMGou4OSa4d6FcpPyq
         /zgYS6Vmdh5JTkblC1nHpKd0RA1Pu1hXBQuJ6p9A39fSqRHKVTJzcSDCyQByPp5fASBo
         hR9L4y9KGAsNc2eZC9KrcGt+d/+djZHE1vBV0X5MKNdzH8CTob8sBBbvCpuLHl3pFtdx
         s2R0acSNxFb7glfuSj7v2CUw9AH38tfGgNp0ZVQWW8oiEGOHTEfFEunvin/D6t2Z/1It
         PmWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089457; x=1798694257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=NzNoOUMTK3E2sMTUOqyVTcOj4WIqJ74/jT03mdrCCdxD5rTtPemg2Joamy6zq1B2nP
         Q1QydbBq3hK4wGRSETYN/zrfn4siP609i9ct8/wRRo/74FctadwCIiS2jsNKn/nBJnlf
         jMlmTom1bVZKQn117MjAW7+R9ggfvhnLZUjrxb4/WML8yRy5QqisEVF5Z966pBBk/8XK
         ciMFGTEQTfxVvkAi9oXTKBaA+KRqQtoYdA5id84wjBcVEmZmT9AZKTjDQdIPojP9hvYu
         YIvXtXH3MTRJobhcT5ychAvrY87Hqe4uvCZmcrhJfKHzt6Xb361DzJNIbbkJUAIJWGQE
         MYXA==
X-Forwarded-Encrypted: i=1; AL+hErHjTgA8Pc4RSwm8r1PHaAzsn5PrU35BySWJrarAQEXz/mnbu3Fo21XVmHSgxz0LzDXWw0d76BvamwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdqX1mLz2XUKRybzbTwoNP8g+N2bKP9oLrUXiOL3NseQ1qKDKg
	GZy6qkkrQ7iuI2Z4cogRYeciQ+Y8Gg5Jge1Uq3h7e7IJVZe1hDpjS34VAdwNaDxyVac=
X-Gm-Gg: AZFdTZfgu0yAYJPMjGwECmKv9MCQIMIDXScHYAUY63Kpe/ci9++sznaAUl3y28XCewr
	kwUrAEoGa+tJqPqsuy+2hq2X/8Nhhp8d7VMhXAcOB3KPcmyQZIvUMAjpcameSV694AfG/S1IOfx
	ueQ4Gyu10lBvapFfzFMHi+I0yNeOoZfqdIZRdvrw612QOGKNpZsNffxQFKSkd9N2qajpfYGteHy
	tO1HpkzdnQcMFMRCqfwoZDTw/1fIc8Rp4MXIqPFj8+vXTpbSwo79y6vvRbVzHnHpi7RtuzisWg2
	3JWoVMhBIpjJnpCioq8BkeZThFPMExedLkOgZaOZ7Tofl+crfCP+WJ8cn08vgR1hZCI3aqBdQxd
	XLHbFy1oSuH7ARj3AVxmjoGZdhC/B4T4AE/9jJNhxvwsK3I2c+6R9r/IjS2ByfuyDkQEiJ0J+kW
	x9oLSPdfRujTqpd+NcpRUQRYjv3CqNu/axm/nXa9xTRUynkmHJp8yYaXI+KUce9QvzZ4ermiHzB
	prlwY0x3T1DFMuTV2LjJd4JdQklUW+SoRS99S/wZB1kuCzq1zTMu4ulRp+nTKNKKnNXzFMiqfa6
	ODMNgGczjpKinqZmj+PKiWd8ldGbGQnQSHtMW6hOejT+4k8KjwTbSWpbx7Siew5hQneGe1GfSGR
	hc+R/90OsfFJj6PlP5Q/9zkw25mOH0JVcXw6QDUWcqjjCLS5Ms94oejzgAcR9mEtXXCy53hOSxG
	I9ZUmWsHJ0
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr7106341c88.27.1798089456536;
        Wed, 23 Dec 2026 21:17:36 -0800 (PST)
Received: from debian12.localdomain (g153.115-65-212.ppp.wakwak.ne.jp. [115.65.212.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm51551461c88.8.2026.12.23.21.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:17:35 -0800 (PST)
From: Yuichiro Goto <goto@k-tech.co.jp>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Yuichiro Goto <goto@k-tech.co.jp>
Subject: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Date: Thu, 24 Dec 2026 14:17:18 +0900
Message-Id: <20261224051718.108597-1-goto@k-tech.co.jp>
X-Mailer: git-send-email 2.39.5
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

When a PIO transfer times out, spi_imx_pio_transfer() returns with the
controller interrupts still enabled and spi_imx->rx_buf still pointing
to the buffer of the failed transfer. If the transfer had no RX buffer,
this is the dummy_rx buffer, which the SPI core frees once the message
has completed.

If the pending data is shifted out later, e.g. while the next message is
being prepared, the interrupt handler writes the received data to the
freed buffer. This can be reproduced on i.MX6ULL with an SPI_READY
transfer while SPI_RDY is never asserted:

  spidev spi0.0: I/O Error in PIO
  ...
  BUG: KASAN: slab-use-after-free in spi_imx_buf_rx_swap+0x3b8/0x478
  Write of size 1 at addr c71bf100 by task adc-test/140
  Call trace:
   spi_imx_buf_rx_swap from spi_imx_isr+0xac/0x3b4
   spi_imx_isr from __handle_irq_event_percpu+0x154/0x4a4
   ...
   __spi_pump_transfer_message from __spi_sync+0x9f4/0x1090
   __spi_sync from spi_sync+0x114/0x1d0
   spi_sync from spidev_ioctl+0x129c/0x16e8

  Allocated by task 140:
   krealloc_node_align_noprof+0x250/0x33c
   __spi_pump_transfer_message+0xd44/0x1630

  Freed by task 140:
   kfree+0xdc/0x2f8
   __spi_sync+0xae8/0x1090

Disable the interrupts when the transfer times out.

Assisted-by: Claude:claude-opus-5-6
Fixes: ff1ba3dac08e ("spi: imx: wait_for_completion_timeout(..) for PIO transfers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuichiro Goto <goto@k-tech.co.jp>
---
The fix was written by me. Claude was used to analyze the KASAN report,
to review the fix and to write the changelog.

Tested on i.MX6ULL with v7.4 and KASAN enabled. Without this patch the
report shows up right after the first PIO timeout. With it, no report
after more than 400 PIO timeouts.

 drivers/spi/spi-imx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-imx.c b/drivers/spi/spi-imx.c
index 90d5b635c382..0c2dc05f60bd 100644
--- a/drivers/spi/spi-imx.c
+++ b/drivers/spi/spi-imx.c
@@ -2012,6 +2012,7 @@ static int spi_imx_pio_transfer(struct spi_device *spi,
 						transfer_timeout);
 	if (!time_left) {
 		dev_err(&spi->dev, "I/O Error in PIO\n");
+		spi_imx->devtype_data->intctrl(spi_imx, 0);
 		spi_imx->devtype_data->reset(spi_imx);
 		return -ETIMEDOUT;
 	}
-- 
2.39.5

