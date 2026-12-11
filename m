Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981496;
	b=pVUDsJqSp1tfDUqfx/aNj7Qn+wusRXRzLNpffyC1Uit8qAfmTrtA2kf43Il09jY1EYRY
	 9kWnrMlGKQDrzsA+bEbOcp9xjjvHRGqsDuNJ3eKHU4L1H7oeWkvSCUXfzMxpsvV9CjVnH
	 IilV0jP48CF88g5344X1bd3akQkcFrVyE2DuRsiVAHDoL8ehz070ealKKeBUE5ZC3JK9W
	 t0NiTbXNLxHv+2zBUxHdny+HnG1GRhgPLw9WFS0oT8uvRGH0vV9UVBNeW+VQJDAUmGVIf
	 p7M1HXq9EPQiORXOVnpieTGxjDj8/3UKH8zEV6FGio/cagg+WQboJv8YYNngJ9Ko87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981496;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Y9my2kV9Koe8vw7e/FgkRw0nNjuHe9M/+ba1mFUZd1Y=;
	b=vP463YqBoWKARTsUZ75A3tuufvu0AhLVBZCaCOWt0/D6PoXEs4Dw5RhC+k4rf9NZL0bt
	 OCiULN87E2io3NPSrWH6THP4dNRrmoaXd6dmajIH/GXUJAxxM0HpBaA5JetuwHINEjyle
	 CPSyLBxxj0/aNxdkEzp1sqEBbcgcW4/hK2OVtHnVHKKGLP5ulHHC24tx9sifMccyZpIG1
	 WyoX56AbF3TQg9NRUq5fAXGjhliFZnO7mXtJEgbJMuwoyZbMEQlM0Xcw6TkrSQpXlJKrq
	 AhJujEysiY7kAIO+4VtY0g6X0LyvPYUVSBRzvqZ19gnrsvEaKEHxsq9IehlzTITGt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UQCuqkkN;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B05606A31A;
	Fri, 11 Dec 2026 09:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UQCuqkkN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096d9a0d;
	Fri, 11 Dec 2026 17:31:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-spi@vger.kernel.org,
	Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] spi: pci1xxxx: initialize the controller before requesting the IRQ
Date: Fri, 11 Dec 2026 17:31:28 +0800
Message-ID: <20261211093129.586601-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2647182c703a1kunm7627337cd0958
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGEpLVkJJSx0aTxkYS0NKQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UQCuqkkNeUdKof0OVX6MbJgiUpBNEh8bO9LYqpjdqjrVZ66GKGcpma27pKjf8UeQXGhV9RMimEK+b8AAs6MaM9ct/OR3smo3RArTkDsEmTuzf66QtAyjRg/56UbxJ5aVatjnFf8sZ4BcRrB+t64WRWWZd5JkWcmFfcG4BBJa4Vw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Y9my2kV9Koe8vw7e/FgkRw0nNjuHe9M/+ba1mFUZd1Y=;
	h=date:mime-version:subject:message-id:from;

pci1xxxx_spi_probe() calls devm_request_irq(pci1xxxx_spi_isr) while
spi_host->can_dma is still NULL and spi_controller_set_devdata() has
not run.  The handler calls p->spi_host->can_dma(...) unconditionally,
so an interrupt that arrives in that window jumps through a NULL
function pointer; if can_dma is set but the devdata is not,
pci1xxxx_spi_can_dma() dereferences the zeroed controller devdata and
p->parent is NULL.

The driver unmasks SPI_INTR in SPI_MST_EVENT_MASK_REG just before
requesting the IRQ, so a pending event from firmware or a rebind is
delivered immediately.

Move the spi_host setup and spi_controller_set_devdata() before the
request_irq() calls.  devm_spi_register_controller() stays after the
per-instance hardware setup so the controller is not published early.

The crash seen when the interrupt arrives during the window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  pci1xxxx_spi_isr+0x5e/0x430 [spi_pci1xxxx]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_fasteoi_irq+0x15f/0x3d0
  __common_interrupt+0x58/0x120
  common_interrupt+0x79/0x90
  </IRQ>

Fixes: 1cc0cbea7167 ("spi: microchip: pci1xxxx: Add driver for SPI controller of PCI1XXXX PCIe switch")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/spi/spi-pci1xxxx.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with a QEMU e1000
as a PCI stand-in: a stub patches the PCI IDs and raises INTx before
the bind, and kprobe_widen holds the probe after
devm_request_threaded_irq.  Before the patch three runs died with a
NULL function call in pci1xxxx_spi_isr (RIP 0, stack devm_request_irq
-> __setup_irq); with the patch the same run executed the handler and
completed the probe with no splat (the stand-in leaves its level INTx
asserted, so the core reports "nobody cared" once; not a driver
fault).  Compile-tested before and after with W=1 and default options,
no new warnings; checkpatch --strict clean.

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed823a..a00d18455b6b 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -907,6 +907,20 @@ static int pci1xxxx_spi_probe(struct pci_dev *pdev, const struct pci_device_id
 		spi_sub_ptr->parent = spi_bus;
 		spi_sub_ptr->spi_xfer_in_progress = false;
 
+		spi_host = spi_sub_ptr->spi_host;
+		spi_host->num_chipselect = SPI_CHIP_SEL_COUNT;
+		spi_host->mode_bits = SPI_MODE_0 | SPI_MODE_3 | SPI_RX_DUAL |
+				      SPI_TX_DUAL | SPI_LOOP;
+		spi_host->can_dma = pci1xxxx_spi_can_dma;
+		spi_host->transfer_one = pci1xxxx_spi_transfer_one;
+
+		spi_host->set_cs = pci1xxxx_spi_set_cs;
+		spi_host->bits_per_word_mask = SPI_BPW_MASK(8);
+		spi_host->max_speed_hz = PCI1XXXX_SPI_MAX_CLOCK_HZ;
+		spi_host->min_speed_hz = PCI1XXXX_SPI_MIN_CLOCK_HZ;
+		spi_host->flags = SPI_CONTROLLER_MUST_TX;
+		spi_controller_set_devdata(spi_host, spi_sub_ptr);
+
 		if (!iter) {
 			ret = pcim_enable_device(pdev);
 			if (ret)
@@ -984,19 +998,6 @@ static int pci1xxxx_spi_probe(struct pci_dev *pdev, const struct pci_device_id
 			}
 		}
 
-		spi_host = spi_sub_ptr->spi_host;
-		spi_host->num_chipselect = SPI_CHIP_SEL_COUNT;
-		spi_host->mode_bits = SPI_MODE_0 | SPI_MODE_3 | SPI_RX_DUAL |
-				      SPI_TX_DUAL | SPI_LOOP;
-		spi_host->can_dma = pci1xxxx_spi_can_dma;
-		spi_host->transfer_one = pci1xxxx_spi_transfer_one;
-
-		spi_host->set_cs = pci1xxxx_spi_set_cs;
-		spi_host->bits_per_word_mask = SPI_BPW_MASK(8);
-		spi_host->max_speed_hz = PCI1XXXX_SPI_MAX_CLOCK_HZ;
-		spi_host->min_speed_hz = PCI1XXXX_SPI_MIN_CLOCK_HZ;
-		spi_host->flags = SPI_CONTROLLER_MUST_TX;
-		spi_controller_set_devdata(spi_host, spi_sub_ptr);
 		ret = devm_spi_register_controller(dev, spi_host);
 		if (ret)
 			return ret;
-- 
2.43.0

