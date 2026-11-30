Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796011503;
	b=bRzzdZe/5CWmyMbIOhmndnwvkFCqbborZgGQDmGBA5oIrxIeiiYKEzFCTBQZg4YWmI4d
	 NjSXh3mIetFTL1OWu1223fczl06wdkNVianC/wZpnpr7e4Z6hzzgaHxyWfV/UZ7Usbvt3
	 iGeCa3gj2y1+wPR1OkQt2CngS8fYb1GKSpRJVeax3cuwKi7J1bb79BId7rOKyJDZgRPs6
	 lwBhhNPvMISHh1nrIldpcyqraASH1PuBBD4RsQ6bepIBsNuWSTNBbcKbl13RD06PC5aBq
	 Z03Q7esu8h62TsGbeX/lQjgbKbkM+FgWdThGZWaR146BsH0qmx5dl1gkYzzqMvRjEag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011503;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gmaeZZMyusLLx5KIh+BgdLsZCMecJLrVuAQ9eOjNZGQ=;
	b=OZibQ+7xqnx0sFkvpFrIIuCBrziKrAh68CyeZMXdPtu4XeIo40thYNnr4gUkxXeuzdam
	 l+kWdpzRyNwHkJYbYSKtdKBbTAHE8ZDe7/e9cVrEXGBn8I/i9mHQmklM8ECIVuLoX/QE4
	 3eS+uX95C71I8K82y6nZ03atqLbM7J/dlGemMpct3iSiZFpgK6+UrW4gavzJt9BFyfOT7
	 BuJYegr7QG5MiOEqyydu4yin0K96rEBEViCHtKRcYjHFrL3USgezo3I8s5hP+IEJFUL6g
	 smOMFqy15sKh+Qx1EDA5uVebGnJAA6RiWRWCfSgewZ1UIjWnbfq630LXtFRWH6/P7Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYexrj+6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928ED606A31C;
	Mon, 30 Nov 2026 04:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYexrj+6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796011503;
	b=ehYxmTfKqXSQrB97dBjdM33u2XXxqpXjaGkVlf6jyeZdmYFS0BtvPaYSc7js2xWK0Pww
	 mKv2E9PGhVGKtweuU3tbHBw7yynCB1ZAja3ndZS8+PD1U7OZfoeadRLPPItW9af666B9H
	 hjhK3PAnlSny/47qoLs4CSF+02s3NQr+uO+R7/8CV5ueS9k5HcF2hTgAOpZmP4bBp3B+6
	 a47UE2YYsX47O0WX1whi8wvDVctQEims51NL4p1gr73rjmWwi/ergUbaGjgzwrPM2G+Hh
	 l95br8MPe9cRTx4taPy3fCSn46yW8kkxtgmx++8N7GN+/bbvG16LXNugxGXTV4DZVow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796011503;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gmaeZZMyusLLx5KIh+BgdLsZCMecJLrVuAQ9eOjNZGQ=;
	b=kV7S8zYVOyNcJUpqcCRxwHvW59wsQM7No59IR4u0MgVCZEtA0QrpDYGfXyaICg68FE1Z
	 cQ8qH6T3djyxroCb9GwJFTEf/b9djwrwI2nBaoV51Y5n32jrvbxIBN6an04wkH78tqb8M
	 4jpXmJujDSNSmeAwsPUYFxEXPUVmnbwHtRAXQN4eaWmbyDDsaCGqOQhSvUNnEppSDW7lu
	 m6MIBEuY6oZtdBUUx+ZRcxte14Rg+5U9q91y2dcYlDHFKCycEF+uWJrWSZKJ7Ft1IN/7g
	 1QJB1HfPkiZdjkNtWQ5uR4XdbK5w95vwRDBpCwuOnHqFTWMqguoEfy83C6S88vLapww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9355E1F00896;
	Mon, 30 Nov 2026 04:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796011503;
	bh=gmaeZZMyusLLx5KIh+BgdLsZCMecJLrVuAQ9eOjNZGQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jYexrj+60urFiWh0n4nPgUE/ezN9+vszT0+qPef8EH6rOwTKJjrc5SLWHD76qyWz8
	 Hj+oKccU0DZDioiQIjR8RNQGVRs8f+iDRrhZ9DgE0IfiNssLB/vYDXN4N2UZJFDXtn
	 UiVfip84AckfmG+BSgTmr8ooE/xYiOI9USR9CZOsf1gN8YfP6xyTqRWDIcWdInh9tK
	 wkzoa2OuLrIYzDPPGh1CStJVzPWVjZeIX9SybG4pMIVJa0Xtca7glWHVWqtN2iI4FY
	 n1H/9jXi6eMcWpM1vLkqUNvo3XiUyHNkXEBag9n8TyJsLVI3NBasJfk8QXGTGAFKIm
	 yFxtzAjNyae9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E60CE4E688;
	Mon, 30 Nov 2026 04:04:58 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 22:04:59 -0600
Subject: [PATCH] spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access in
 PIO ISR
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-kbug-l032-v1-1-1d8c3bde584e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOr1DGsC/yXM0QpAMBSA4VfRubZyJlu8ilxsHByENqTk3Q2XX
 /39F3hyTB6K6AJHB3te5gCMI6h7M3ckuAkGmUiFKHMx2r0TU5JKYXWKGpXJFGkI/eqo5fN7ldV
 vv9uB6u0dwH0/OMlK2W0AAAA=
X-Change-ID: 20261129-kbug-l032-b731716a56e7
To: Mark Brown <broonie@kernel.org>
Cc: Thangaraj Samynathan <thangaraj.s@microchip.com>, 
 linux-spi@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796011498; l=2574;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=QJn4He4aR8JBMfYzm+B8xD+m+lr1eMkR8PGie8MwWBE=;
 b=oH0FJKZLWtmoBrDEzs1+zwjbPz3rs8JX3OXJGsiMRDXPri+sTr8MBDdvcO5R16nQypXP8Now/
 LMT7XeW4dX5DxpCCq/5uCYPhNMmjuLRu+3h+teI5nw5deMvYTa8i7Xm
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

pci1xxxx_spi_isr_io() completes a PIO transfer through
p->parent->spi_int[p->hw_inst]. spi_int[] is filled in probe order
starting at 0, but hw_inst is the hardware instance number. The two
differ on devices with subsystem ID 0x0003 (driver_data 0x11), where
only the second SPI instance is used: probe allocates a single entry,
spi_int[0], and sets its hw_inst to 1.

On those devices the handler reads spi_int[1], past the end of the
array, and passes that pointer to complete() in interrupt context. Even
if this does not crash, the transfer waiting on spi_int[0] is never
woken up and fails with -ETIMEDOUT.

The handler is already passed the right instance, so complete its
spi_xfer_done directly, as the code did before DMA support was added.

Found by an automated code-checking tool.

Fixes: 9538edeb72c9 ("spi: mchp-pci1xxxx: DMA support for copying data to and from SPI Buf")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Not tested on hardware; this needs a PCI1xxxx with subsystem ID 0x0003.

One thing that could not be checked without the device: probe unmasks
SPI_INTR before hw_inst is assigned, so on these devices it touches
instance 0's mask register instead of instance 1's. If that interrupt
is masked after reset, PIO transfers time out with or without this
patch, and probe needs a fix of its own.

v6.9 to v6.16 also have a spi_int[SPI1] lookup in the old DMA interrupt
handler, which this patch does not cover.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/spi/spi-pci1xxxx.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).
---
 drivers/spi/spi-pci1xxxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed823a..5d3bfa1815e0 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -713,7 +713,7 @@ static irqreturn_t pci1xxxx_spi_isr_io(int irq, void *dev)
 			writel(p->hw_inst, p->parent->dma_offset_bar +
 			       SPI_DMA_WR_DOORBELL_REG);
 		else
-			complete(&p->parent->spi_int[p->hw_inst]->spi_xfer_done);
+			complete(&p->spi_xfer_done);
 		spi_int_fired = IRQ_HANDLED;
 	}
 	writel(regval, p->parent->reg_base + SPI_MST_EVENT_REG_OFFSET(p->hw_inst));

---
base-commit: a8e3a6453f2a83790fa29b462cd8079667912a18
change-id: 20261129-kbug-l032-b731716a56e7

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


