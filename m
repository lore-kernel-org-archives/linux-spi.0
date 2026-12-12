Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067741;
	b=aSSITJJzvzNkZ2KbKjBODyKJEnlz/AS12VEIe7s5IjxBFxJrvcVmxMV0Ow1cXo0SNALP
	 8kY66OFVyecaACLWqTCv3rzom0819dWH8DAcsFszDd0Ktj8JLNeXTMCyC22R4FlGsk4d6
	 cJ1MfEOIH37FWFEN5tVzvdBRMRCAvtEt0Ir22AVrxvQgbxkZqk8yMp6e3voykiJoBf8nj
	 IYF98QnVCyuiwvCQEFDNAiIdaEExOBTlqGhn89szvhKA3BSfCWiBexhEb4u/5AauUK4F5
	 45leGEgSoKYf08oBxUOweIrhgmsu6i/0UZLx9PtkAAAdMgCr85EzkOMLNbSTcD7f/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067741;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=e06DArA1AJUCM+tuq2p1yPDOMkVEXulnZbpL4JNj8fE=;
	b=iGOfl5ljxRjo9U3mXBbzE/j48RBbGj4oXth5lp7kd3MFZi1rVWlKCEgixNNrgwB3wFUg
	 0/NeNBGDbdUSrU626sXGKRmP2dcyLybv5osJ12A5AU++P0luk16MF08zu/din/2cmhKya
	 34l/tgqUtAxWkHGQndZHoucCH5S10etNGiwHOmPNoC0Oyw+q2DD5K/AFxuUTJ8zVRKS9k
	 RMfi5tl23f+IvU5xI2R7HxAgJ+M3MkxzvlH7oxEcmdDQctulDy9ytY8N7CBMyyMjYUqln
	 4dCCV40Fq9/Awbs/UNglK5OqhypWpETi3JUCsqGeaKAhrxC/XhWK3ylXtmEszH5GNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=a99SPzhn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCEF606A31D;
	Sat, 12 Dec 2026 09:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=a99SPzhn
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad92a3b;
	Sat, 12 Dec 2026 17:28:56 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Alain Volmat <alain.volmat@foss.st.com>,
	Mark Brown <broonie@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] spi: stm32: disable the IRQ before releasing the DMA channels
Date: Sat, 12 Dec 2026 17:28:55 +0800
Message-Id: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2699585d103a1kunm1c5616a71110ff
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSE0ZVhpJSU1JQkxOGUtNGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=a99SPzhnqECbuSTFIvc2R7vd9DjIuRBvTZa8jdEC4g0CtqKP5qbEMVFyeKR44XGfLH0HttbZoy5QEKCJOtpOP50i6zpOhyy7cPghpV4yb7VCo4vNOWraHYu7ZZZFbRcF7b+R1517IHpj59qfHeh/Wzjrv6DWrsD2+nP9L68rRiU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=e06DArA1AJUCM+tuq2p1yPDOMkVEXulnZbpL4JNj8fE=;
	h=date:mime-version:subject:message-id:from;

stm32_spi_remove() releases the DMA channels while the threaded interrupt
handler registered by probe is still active: devm_request_threaded_irq() is
only unwound by the devres release that runs after ->remove() returns. An
interrupt that arrives between dma_release_channel(ctrl->dma_tx) and that
release still reaches stm32h7_spi_irq_thread() -> stm32h7_spi_disable(), which
calls dmaengine_terminate_async(spi->dma_tx) and dereferences the released
struct dma_chan. On a provider that drops its per-channel resources or the
channel object in device_free_chan_resources(), this is a slab-use-after-free.

Reproduced on Linux 7.4-rc6 built with CONFIG_KASAN=y: the threaded handler
runs after dma_release_channel() has returned, with the IRQ still registered.

Stop the interrupt before the DMA channels are released: in
stm32_spi_remove(), after spi_unregister_controller() has returned, after
spi->cfg->disable() and the runtime PM calls, and immediately before the
dma_release_channel() calls, disable the IRQ on spi->irq.  The disable is
deliberately after spi_unregister_controller(): that call unregisters the
child SPI devices, and their ->remove() callbacks may still perform SPI
transfers which wait for completion from this threaded handler
(spi_transfer_wait() waits up to len * 8 / speed_hz * 2 + 200 ms);
disabling the IRQ earlier would make such transfers time out.  The DMA
channels are still valid between spi_unregister_controller() and the
first dma_release_channel(), so the handler can run safely there.  The
handler stays registered with devm_request_threaded_irq(), so
devres_release_all() still releases it after remove() returns;
disable_irq() keeps stm32h7_spi_irq_thread() from being invoked while the
DMA channels are going away and waits for a hardirq or threaded handler
that is already running.  No explicit free_irq() is needed.


Fixes: 6f486556abe3 ("spi: stm32: renaming of spi_master into spi_controller")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_KASAN_INLINE unset,
CONFIG_DEBUG_SHIRQ=y, SMP). The DMA channel and its provider are modelled
by a test module because QEMU has no STM32 DMA controller; the spi-stm32
driver itself is unmodified. Without the patch the KASAN report appears in
5/5 runs; with disable_irq() placed after spi_unregister_controller() and
before the first dma_release_channel() the same test shows no KASAN report
in 1/1 run and completes normally, while the remove() window is still
widened and the fake interrupt is still raised every 150 ms inside it (the
interrupts are discarded because the IRQ is disabled); the handler is still
entered during remove before the disable point. Builds with zero new
warnings and checkpatch.pl --no-tree --terse is clean. A reproducer is
available privately on request.


Default model, the freed per-channel resource is touched from the driver's
threaded handler (the report function is the test DMA provider callback):

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[    9.920091] BUG: KASAN: slab-use-after-free in terminate_all+0x47/0x60 [test_env]
[    9.920114] Write of size 4 at addr ffff88800beaca00 by task irq/26-spi_stm3/81
[    9.920332]  stm32h7_spi_disable+0xc0/0x1a0 [spi_stm32]
[    9.920360]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]
[    9.920909]  dma_chan_put+0x196/0x210
[    9.920924]  dma_release_channel+0x60/0x150
[    9.920940]  stm32_spi_remove+0xdf/0x180 [spi_stm32]

When the provider frees the struct dma_chan itself, the report is in the
driver:
[   10.279893] BUG: KASAN: slab-use-after-free in stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
[   10.279922] Read of size 8 at addr ffff888007d40840 by task irq/26-spi_stm3/81
[   10.280134]  stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
[   10.280161]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]

 drivers/spi/spi-stm32.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/spi/spi-stm32.c b/drivers/spi/spi-stm32.c
index 4c3ae546a..05d8d6575 100644
--- a/drivers/spi/spi-stm32.c
+++ b/drivers/spi/spi-stm32.c
@@ -2576,6 +2576,9 @@ static void stm32_spi_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
+	if (spi->irq > 0)
+		disable_irq(spi->irq);
+
 	if (ctrl->dma_tx)
 		dma_release_channel(ctrl->dma_tx);
 	if (ctrl->dma_rx)
-- 
2.43.0
