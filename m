Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593563;
	b=iTkVikx+nM/C7BDbLso1HsclU7Xtod87336xULDRZesesnviEcLStII60fVYGf/xTmNI
	 4g7M3r9C7XqdgoyWpJWPShF56aGPPtcPqf9Lz+sQDhQBKb6y8Ac5QSD9O/JBF1KICOtgG
	 GJAst/YXpiuxgRRHB5Q12jPRhbRJ30BwelJ3/fWR7ALFE8kZInNd8PW1hfgtNwtMnELs9
	 id/Itc+95vJA+4sqEUa7szkJhpZOvFRAHVZh6ObGQtKzrRuEQfpVKxL9jexDl78ebrxYd
	 L4HN/hRQdDPJ0ErFAvpNY2mygO5TkNTDrklhODAAHDNGSEY13fJJDtrf7YnpzBRrQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
	b=rHRg+Ml/QWKHN+qLIZ7KNtQyfGryRU9YEN3+u9wcsrX3f1lFDc74W1t9CETpdcSG/79d
	 EFar48MUQDg60LryJIXCv8wWoBXSWkXjAwDREHAW0FWJEjOuJ70zOKxrQsfTiMMlsXN9j
	 X3K/y4104JbLyTBA0vncBCxGIWk1T/k9cICOBsFhjM2fwU7K2yAlKka2FzhwJimRmA67x
	 VH9LqoudrH+A8Y5q0HyJjXM/D/ldf4QzptTZPaJaClaEWIsGQEJp0iM0a+rmIBQGeK3fO
	 vKIX9g+x31RGPiXiA5OWIciaZ1PA//ZHW+LqDw++LHA5pbKs5W+CKt4YafDQTzD/ntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXwFSCPI;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EB0606A336
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 11:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EB0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXwFSCPI
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1235429f8f.3
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 03:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593562; x=1798198362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
        b=TXwFSCPI9RgDBiLkaXEqQmSIV8mejeD1kn6IQfUYZb2mDTkQLQzhTIQvSI9tGIg7qd
         BNAVyQF4Jclu2b1RqyfnZXAr5lYby0Ja7FMFrzxa/tY88vA/2pAvnjZCJhpO/MawIv46
         MraKoDM+yczAcwMBFpaMy7aKR4qZ1ZUCo2ug6uIgx8nV6OZjCeH7P1NBk8IvX4kh/DBp
         WPWsBCNoYxz40TSVgEZXzkd/FQDSD4hq43nOvXS5Qj1hQJ9toH7vBesawpoQywXhc8xx
         DGaNwGO6NdGdNJ1DrojSXkcTkyE41weqTVH2ExKaBdQ6MBnjwtUCB8N5eaK6YPepvMXC
         iEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593562; x=1798198362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
        b=2WGc7agOjQgoV9TFZ3bOVLCZER/GgFxWvlvqW/JgpieBMh7YvekC4MxL5xtrNBw0km
         XlJ2iHdcgvDMaPqd1HTV4509c3sm9hiO3oD1/jT1e5HvJ3uaq9gzX8y5BTfdSKgmd1sh
         E3kjntW4Atm3PK5uJI6jIs5sAN6iQVMH0pl1AsI4og0tqmNFp97rsbD9awk4zSGUXSxI
         7m5/QZ+7+FciSe2n3a8JTGB0pMD8hD/2us8hf5ZPWYOQlCIJRwQCte2NdHvKwndoVXzq
         F4ycrktLgU7UOpo9sZXTM5J5rtRXQXWeZlLgZq8uhycBjZxHw2354aIbSOArJnfUy2og
         y/cg==
X-Forwarded-Encrypted: i=1; AL+hErGYiiW2fEJJ+2cFr6vg6dUFXy0+J4RBZExoBE470iMEZmM6mbgmEIjoQtHENNdgRGes6szXszaLcUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkAQm1Zwxbgj3EEPJgagG1Yb24yKhNBcjhWCOeU3fYnDmNXMiz
	MGV/3TNYPQFWvAYocXC9kNJGyez8CiCLr+2m8sXCDXtsxHJhRAZUgsSw
X-Gm-Gg: AZFdTZcSvNGmuXtX4GhlZRG2fTYap1/wQciVZS/IeSstDhZHcZeNv2thSxff6trRqfV
	YVEjj0aK7wBcO/nA/CbtPxFCpPpyW3G8KjSKQF9/wXQQY5GiDKnoBCsc37htjr8GvITQa/me5D7
	VM3RBidF7Z3KqP60VaKVOYHG/DOujArLnU/VIrbJHaMKyZgVMu3I3nNahEKrXbdjyEpAk1UKKu8
	/UqvNZIRpoHTdTvlj+Oy8fgruYpyD070R8SBRlnF9Zp8xw89FRpVtk3i5+wo0UwbrHp+ZBc2zAc
	JSiiK0oE1wYWGoDtRnN0l0g8aLbEau1nz57M97USywwn5SYocBltZyXAtv9jb9VxZVhr2EAepwB
	d580RoL3Sj/AnPTFqvjVkDLnukkFvU64/64FApeLQVbgVyjP/jtg/PAdZY+0FtGJoHvwg5A2umg
	DOZg2J0eV2wMRcY20pMWS6fa6pB/+hfMWYLeKdCSrtbw3NYVAx+HnMXlN+O4h0Oaz3alpKdWYh/
	N6oEBT3m4DWQxPOMfpFDUFRJGPG1Bk7Qttc+u7t5eejq3UVQA0qudiSVqhkdI5XANUv5ubn7+Fd
	3hmJjl3aLJ8LpbDveifh0QtxMsTPT4I6K9RHyFKZd3H3TQ==
X-Received: by 2002:a05:6000:1845:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4ec202fcf00mr8594729f8f.44.1797593561368;
        Fri, 18 Dec 2026 03:32:41 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm18245714f8f.37.2026.12.18.03.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:32:41 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: broonie@kernel.org,
	linux-spi@vger.kernel.org
Cc: Weibin Liu <liuwb@xiaopeng.com>,
	Thangaraj Samynathan <thangaraj.s@microchip.com>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] spi: spi-pci1xxxx: wait for the SPI interrupt before clearing transfer state
Date: Fri, 18 Dec 2026 12:32:29 +0100
Message-ID: <20261218113229.1266772-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

pci1xxxx_spi_transfer_with_dma() clears p->tx_sgl on exit, but does not
wait for the SPI interrupt handler on irq[0]. On the last segment that
handler starts the DMA write for the RX buffer and only then calls
sg_next(p->tx_sgl). The DMA write done handler on irq[1] can complete
the transfer in between. The waiter then clears p->tx_sgl and sg_next()
dereferences NULL:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  CPU: 0 UID: 0 PID: 7665 Comm: pci1xxxx_irq0 Tainted: G OE 7.0.0-48-generic #48-Ubuntu
  RIP: 0010:pci1xxxx_spi_isr+0x17f/0x290 [spi_pci1xxxx]
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x59/0x230
   handle_irq_event+0x36/0x90
   handle_simple_irq+0xb1/0xd0
   irq_sim_handle_irq+0x6d/0xb0
   irq_work_run_list+0x60/0xb0
   irq_work_run+0x18/0x60
   __sysvec_irq_work+0x20/0x100
   sysvec_irq_work+0x9a/0xd0
   </IRQ>

The timeout path has the same gap: it synchronizes only irq[1] and
irq[2].

Wait for the irq[0] handler after clearing spi_xfer_in_progress and
before clearing the transfer state.

Fixes: 0b591332a2bd ("spi: spi-pci1xxxx: quiesce DMA engines on transfer timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a stable backport of 0b591332a2bd.

Tested without the hardware: a test module calls the driver's
transfer_one() and its interrupt handlers with fake register BARs in
RAM, and the three vectors on an irq_sim domain. A hardware watchpoint
on the SPI event register holds the irq[0] handler for 30 ms right
after its spi_xfer_in_progress check, while irq[1] fires on the other
CPU. On Ubuntu 7.0.0-48, which carries 0b591332a2bd, every run oopses
as above. With this patch 5/5 runs pass: the waiter returns only after
the irq[0] handler is done. Not tested on real PCI1xxxx hardware.

 drivers/spi/spi-pci1xxxx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed82..994f7af5f6 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -683,6 +683,7 @@ static int pci1xxxx_spi_transfer_with_dma(struct spi_controller *spi_ctlr,
 
 error:
 	p->spi_xfer_in_progress = false;
+	synchronize_irq(p->irq[0]);
 	p->xfer = NULL;
 	p->tx_sgl = NULL;
 	p->rx_sgl = NULL;
-- 
2.43.7

