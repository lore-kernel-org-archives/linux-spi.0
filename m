Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980672;
	b=pOhWPVTOxDfIkQeCxXGeohRVGrZlMJ31rxqnnfZN4XaECHYpfh4hGzc2cnoh/ZqxsuOn
	 cAFUbIrHtfhYFuG960IU0gAy6hxs6VvYoCLhSOw2nlYykRFGuimuGp0TO9DmB7RvdB+4/
	 gT98OxYwdUwZBujr8l+uvYTtYJVj7dN39RRAuEcVliPhQXIIGwJ9aHXiPb9i8xw+zYLwe
	 yaT6pDQxckDyHMkF20PSFVN/MmqiUdQSw6b6O0R5tUSchQOGaLwlm2wTuLQobc1vwo9i4
	 qVx3EBGcuZYfHmUYN/M9TGGaJMG2e9Jp6j69sL5PDjMQL9pfzLqs3Eb9yk7tWkt6P7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980672;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+V66d/PZmpBenUg1lLocziCB1gBiPBXWKGigMgseIS8=;
	b=hMSWUKLkkaZNhj0X+vxiie1EtBe9C6oQa4gLKLKjkZF+LSwwtX2k+2Rj5emHtI6jwvoY
	 /0/v4rfj7oT7T9QVXoye+jRzT9QPD4chwr/GcmERhzEpDntKIY1L3PcSRfcM0Flv6zd4L
	 dVL9inl/0+Ww1xC4qofwCYeEwVYXFfyv/11m5n+yt2uY6dQUHmAUkK2Ba1xjy8wQFXaxn
	 4rEjjPVwCPW6iHUvWWmgzVTVpysU/uwOSN/pzMFKsTNII2pHcU0bBXW1CSSODeelH5o7N
	 njPSGyzLVLvKxiNaBSMokFQsW1nwQWMf3awaF7besLLMuYuUGq2sLor//OEVZNRWQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DBS4JFDd;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33691606A31A;
	Fri, 11 Dec 2026 09:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33691606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DBS4JFDd
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70963f3c9;
	Fri, 11 Dec 2026 17:17:47 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-spi@vger.kernel.org,
	Kamal Dasu <kamal.dasu@broadcom.com>
Cc: Mark Brown <broonie@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] spi: bcm-qspi: initialize completions and dev_ids before requesting IRQs
Date: Fri, 11 Dec 2026 17:17:45 +0800
Message-ID: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26464f5be03a1kunma9df2fd6cf746
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS01LVh1KQkweTR9ITUwdH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DBS4JFDdT6EROptc4QiSGstNMbvvhbht/t8eXSSr9aBR10p761MkjWwMQH7tEBCSwE7k2GbThAHzT5bK7lJVsFdW5w66TkkgPMOzCLxd5ffJG0wt9SGMCOnDV1lw2CGUInvKrkkZGXM8z/Ok3Ois4K2UCLaj9ySO7o0Ople6T6w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+V66d/PZmpBenUg1lLocziCB1gBiPBXWKGigMgseIS8=;
	h=date:mime-version:subject:message-id:from;

bcm_qspi_probe() requests the BSPI and MSPI interrupt handlers with
devm_request_irq() and only afterwards fills qspi->dev_ids[val].dev and
.irqp and initializes qspi->mspi_done and qspi->bspi_done.  qspi is
allocated zeroed, so between the request_irq() calls and those stores
the handlers run with a NULL dev_id dev/irqp pointer:
bcm_qspi_bspi_lr_l2_isr() reads qspi_dev_id->irqp->mask, and
bcm_qspi_bspi_lr_err_l2_isr() calls complete() on an all-zero
completion, which faults in __wake_up_common.

A BSPI session left pending by the bootloader, a kexec or a warm reboot
makes the interrupt arrive as soon as the L2 handler is enabled, so the
window is reachable without any driver interaction.

Move the two init_completion() calls and the dev_ids population before
devm_request_irq().  The values only depend on qspi and the static IRQ
table, so nothing else needs to move and the failure paths are
unchanged.

The crash seen when a pending interrupt is delivered during the window:

 BUG: KASAN: null-ptr-deref in bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
 Read of size 8 at addr 0000000000000038 by task insmod/78
 Call Trace:
  <IRQ>
  bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  resend_irqs+0xac/0xe0
  tasklet_action_common+0x187/0x200
  </IRQ>

Fixes: 4e3b2d236fe0 ("spi: bcm-qspi: Add BSPI spi-nor flash controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/spi/spi-bcm-qspi.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with an out-of-tree
platform stub that maps a fake MSPI window and six virtual L2
interrupts, and kprobe_widen on devm_request_threaded_irq.  Before the
patch three runs crashed in bcm_qspi_bspi_lr_l2_isr (KASAN
null-ptr-deref followed by a NULL pointer oops); with the patch the
same run delivered 144 interrupts inside the widened window and the
probe completed with no splat.  Compile-tested before and after with
W=1 and default options, no new warnings; checkpatch --strict clean.

diff --git a/drivers/spi/spi-bcm-qspi.c b/drivers/spi/spi-bcm-qspi.c
index 5031b2142479..b2b367ebd21a 100644
--- a/drivers/spi/spi-bcm-qspi.c
+++ b/drivers/spi/spi-bcm-qspi.c
@@ -1605,6 +1605,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
 
 	qspi->max_speed_hz = qspi->base_clk / (bcm_qspi_spbr_min(qspi) * 2);
 
+	init_completion(&qspi->mspi_done);
+	init_completion(&qspi->bspi_done);
+
 	/*
 	 * On SW resets it is possible to have the mask still enabled
 	 * Need to disable the mask and clear the status while we init
@@ -1623,6 +1626,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
 		}
 
 		if (irq  >= 0) {
+			qspi->dev_ids[val].dev = qspi;
+			qspi->dev_ids[val].irqp = &qspi_irq_tab[val];
+
 			ret = devm_request_irq(&pdev->dev, irq,
 					       qspi_irq_tab[val].irq_handler, 0,
 					       name,
@@ -1632,8 +1638,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
 				goto qspi_unprepare_err;
 			}
 
-			qspi->dev_ids[val].dev = qspi;
-			qspi->dev_ids[val].irqp = &qspi_irq_tab[val];
 			num_ints++;
 			dev_dbg(&pdev->dev, "registered IRQ %s %d\n",
 				qspi_irq_tab[val].irq_name,
@@ -1648,8 +1652,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
 	}
 
 	bcm_qspi_hw_init(qspi);
-	init_completion(&qspi->mspi_done);
-	init_completion(&qspi->bspi_done);
 	qspi->curr_cs = -1;
 
 	platform_set_drvdata(pdev, qspi);
-- 
2.43.0

