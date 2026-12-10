Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878009;
	b=zxa3a5W4cuRQ4NHgZR2Lw0iCwWbFAgowjvLtD5+jlNABGIUHQ9rSpz+dY+SeXigGFtz5
	 mar0EmtjX8QqXbyKaiiIWVN2C8GxRQoWZfQIUuV7It+Ote0/unsWps7H3PoJCzUjh3Fk0
	 6KqTKfnEPLp7p9Ez5hkVH3f/Tc+bvcMU3NYNSam/fIUJdP5yual+RpfOyUabMQcMAWozF
	 tMWmRpCqFnCiqa9bgz9UmLgCD1B7503Jwcv93C/yvBhRxNKE6B3FXP241A+NcHdYjO1q0
	 Ss8PLxjbWMJZeVnCAlp+daTv2FDhW/0QOO0Sa9LHUvz5WjTcU73rmnN4Qznwc3NjBIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878009;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rR8JRvgU96SswTkDSLUAvJtXrz+Ijzg5DvRcaaWLfxA=;
	b=4SJl8fl2cUyYR9MgpKGI8AmO2gkWRxRNeSC7ZyL2TgvjDUc5WSjJFlPZRXDPr0n/38py
	 uAbpRREaYXyymteyeRoiX5Nl1ahRhcMswTmndah0E26kuXfvxTAmBW4PH8Sqlqzqm2e24
	 jPNiApuQtyA1Gj20nTc5rBdIDtQV3u1ybAIUYL1Ga/mQRua36uNJsstgCMHLhYS5oGa3V
	 WAthkaFWHo17NokJieZjN3TtvFwbaC7FIwS+N2JPM6fb+n45J6inpfgR1wivdg25Q/mR8
	 R6Fn6gT/54FIiWDpUrWOncLc+/TxxE8oZtR3FaWLfdM3OxRsXPfd1QlDP/K1HBCJx+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RClVJTau;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C6606A31A;
	Thu, 10 Dec 2026 04:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RClVJTau
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878008;
	b=lY/WLj4KTHbShDSioDr2nG6kKgjDaAMbVR5QAmXnHNecVyjSRotP32LKiN6YJjEEsLmJ
	 FgSXLfJxaD+vH4GzrFrynoVX/BTQT6MK1R5UWqj70uYoKwLulRVbhkPuC20VimCSPbzpd
	 cNStafyUnedVg1/5tye+zv9nvoX9IWG4q7naxSfOByM6TvLVgXzK1E4sD1arSOSLouFkI
	 XysipDEpFpyJMJDdB522zvfkBGCXToSq4/LjBdh+2QxVd9LIKBQNB67ti8OOKFAy5tHqM
	 yAo6yhY5RQxM84Jow5bVNF5D/tqxpBjKPsUtzaSuO0d9hYq0gcB/9Bbn0lPtgOSoerQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878008;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rR8JRvgU96SswTkDSLUAvJtXrz+Ijzg5DvRcaaWLfxA=;
	b=gZK8C6ImIEIsOGn0RBBNipMY1YAyprOuZb5Vwxib3WrBKDJqrSpJaIcDz9NfM6MVnIlN
	 Iah4zFeVsreqZTABEeU9BqR8gp2LzTrbXCv+vAFCGt1auw0fjV6eTgrm72C1VzNTYLIND
	 RD8+B5dSkJpm4SW4ZSubvYLoJDyJFgAP82fpQHHhIfjDNUOWQUJPhJs00VzCYgBgzqo6N
	 9u9/pBedtCzHJtPQSyrz6/aj1ApXK0oukYdPISMTIoWqyC2fCGmjt4kEqHHZeFuVFF5QE
	 bi+vmXdU6jwiZcmhtc6hlNGQXSBFi5QWLuyxQYsYzCTL4o856jFz+2XpKPelwhx6j4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CBE91F0092B;
	Thu, 10 Dec 2026 04:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878008;
	bh=rR8JRvgU96SswTkDSLUAvJtXrz+Ijzg5DvRcaaWLfxA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RClVJTautRvLGhymayekjkZ+NDxqIZYUAYpXnupxV8Kma7YXE5mU1l2N+qjQn56MX
	 3BmUsJV1U9WG9VJOyHZ0A69pJP72Sz89fdvOTgcloo4lfvXoQquACj0V1ypoyoP2Gy
	 rP18qfnCCujEcy0QPDlYygSlcPGJkVmP65HgrloYCEnWiqtGCYRYwff15hMpadiG15
	 t59IJRI1SMY2i5as/yJWiiCpE7pGIGd0zXebV5jrL3IJ0u+1BTFGfkkCY9p5WgRRDF
	 UwWWz177iy0Pi07CSyU4e29k0sVgAP18emdciieDPu+ib5MsoswqyGCNKC6cCtVGZF
	 CB8TPx9kJL0Xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA5D351D9C;
	Thu, 10 Dec 2026 04:46:47 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH v2 0/2] spi: dw: add Ambarella CV75 quirks
Date: Thu, 10 Dec 2026 12:46:32 +0800
Message-Id: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKkuGmsC/0WNyw6CMBBFf4XM2pq2tois/A/DopSpjAFKWmw0h
 H+Xx8LlSc49d4aIgTBCmc0QMFEkP6wgTxnY1gxPZNSsDJLLXAipmE1XzeJIzOWoG2UvtTQCVn0
 M6Oizpx7VwfFdv9BO234zWoqTD9/9K4nNO7KSF/9sEowzp5R2Bb9xm+u76WsTsOvM2foeqmVZf
 jI/N6W2AAAA
X-Change-ID: 20261124-cv75-spi-f6e5d4c3b2a1
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878006; l=2419;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=Jqg/GDFJ41gdkC2cIFdq9ogR77p789fUwCMMPVLs0k0=;
 b=lLvXBGYnGXigz9kLpXTdQPBIo47EkLRoDwuzRODI5we8NOmT4SGp/9nWavLOheOsuEUQCJ3JD
 gAEdv8WT95mCDQn0pTX0StDurxugMMXnW5c6NnXGnJuS9K5DSgeIn3B
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
DesignWare licensed block, but close enough at the register level to
reuse spi-dw with a small platform hook in spi-dw-mmio.c.

Where it differs from DW APB SSI:

- IMR[10:8] are Ambarella-only and reset unmasked, while the generic
  mask/unmask path only covers [7:0]. Bit 9 (transfer_done) is master
  only, fires at the end of every transfer, and is never serviced by
  spi-dw, so the IRQ line stays asserted.
- TXFTLR does not support the generic FIFO-depth probe; the FIFO is
  32 entries.
- 0x50/0x54 are not DMATDLR/DMARDLR.
- CTRLR0[17] is a residue-flush bit: it asserts the RX DMA request
  when a transfer ends below the RX threshold, and is inert without
  DMA.

This series handles PIO only: clear IMR in ->init() and on resume,
and set fifo_len=32 in ->init(). DMA, and with it CTRLR0[17], is left
for a later change once an Ambarella DMA engine is available.

Please take this series through the SPI tree. The spi0 DT node and
CV75_GCLK_SSI clock stay out of this series.

Tested on the CV75 EVK via the local cv75-mix branch with
CONFIG_SPI_DESIGNWARE=y, CONFIG_SPI_DW_MMIO=y and spidev, looping
transfers with MOSI shorted to MISO (linux-next 20261204).

Changes in v2:
- binding: make ambarella,cv75-spi a standalone compatible; the
  generic snps,dw-apb-ssi path cannot operate CV75. (Sashiko)
- rebase onto current linux-next (20261204); v1 did not apply. (Mark)
- mask IMR[10:8] from ->init() and on resume instead of touching
  the shared IRQ paths.
- drop the CTRLR0[17] residue-flush bit; DMA is not in this series.
- Link to v1: https://lore.kernel.org/r/20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com

To: Mark Brown <broonie@kernel.org>
To: linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>
Cc: Long Zhao <zl020895@163.com>
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (2):
      dt-bindings: spi: add ambarella,cv75-spi
      spi: dw: add Ambarella CV75 quirks

 .../devicetree/bindings/spi/snps,dw-apb-ssi.yaml   |  2 ++
 drivers/spi/spi-dw-mmio.c                          | 27 ++++++++++++++++++++++
 2 files changed, 29 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261124-cv75-spi-f6e5d4c3b2a1

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


