Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235888;
	b=PBmnBGJPDKNBAbORsBG0FZ77nse6Pnz/W17TPIXb7hYs+cKgKpFiATjmVWDlBJ0IeG7t
	 DHxXOIRlmJdTHuvpZWViY1MP/aEAjZZ8p3y3Os+b5jGZS3Q445sNF0Cr3WkMxgPbYyZpJ
	 cfpKEXU7JipL8vGAoPeb+8y9DMsCIIhUmQsjyxBSLM1cWfQDkC7G35BKwUvMYZGHAwWd5
	 1Yr9HxQP5fS8J32vgVvfUg0Swd1WkBpfKvEHBOshku12GrE+LlplyLqnOE2kquvkMJK15
	 ywGhGCkdDldiCPncrGeoWgUJrg55WaR5kMeUGfd9CAj6kkh3hEjyKj+pHgvHP0kOR4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235888;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tYWLZNn8P81FNEQNnp7IyQe80L1DbqkcK5F786IGN0I=;
	b=aeOrN+DP+1PHpRMeyCXz1ucf27QOpeITF7HYepX4VexT4N9GWDlWOaYIuc7lpxovdn/1
	 Eyo8TX87ceVrkTiCuBUGe/Enph5Pzu10o8zBN2GVHY/CRpCo7htm7+5U+J85DmeAPO3Ke
	 +Trt5p69IRXyKCgv4asqI15xmYLnuAoj5uBZdsEtrFBO4oDu+pwqiE/xuq+JBPKHS7BTr
	 7U+/yQw9XUGiEB1mtlA9fd0fnQYBIlCku3Z2iGrf22bcTs0yHKqZCDWgYR83mAaFIDfWr
	 CQJ3/psJGz6DFDwpXjkAbEbEZCxY5oXLIheelXG8khpf4JjEkY+jwegVQJ4TUurvf+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f6/Bi9oU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7364D606A31D;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6/Bi9oU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235888;
	b=f/LveLnv53+qx0l/3US3QMKG7HuAu6CFQ3fn86lQ3HZBCWiF8TMNBeN9KgKWRMvTPfga
	 7TEx7OHoZm13BP5vgYb0CKVSIBaj52AwNhyiOeuZ8dr1et/fPLcsgbp/5y+M+hNXOwvVb
	 ZM4SyIIgB6mOKEuGQUxWDCCSpo/IoGSKNyprYrxPPV3jqfVCPw4X8Et6JgwxRT3B6dOgF
	 Etb6GvGfEutEXAOmQeQeIeT4IRBGmlQvo2kOuuqegGOipKUd+/3P6hO1r5qPGYkBQK7aB
	 us3fEnNGj10ef2/2+TsvueaQ2thzW3XztRcezGZ3lyAFAhB+vMb4M23GXjbCeDM5ryA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235888;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tYWLZNn8P81FNEQNnp7IyQe80L1DbqkcK5F786IGN0I=;
	b=KzAyzBL969DifURiC75mFoZt5TXXDnmZWjG6lLEKmh7hMIxRWbkFA9Is52q8jGrTunhq
	 8x7fTglHeqDZohkP8XdC6/DrAmwfedFRkjT2XI4HeKW4MxwY4xLO1bUuxg2jry3g1L0Oy
	 m4CwbYsjFN64lVAsZ4Mpf/WyLTxfdXdbpEsCiP+47Q9OZXZJsMujndWP5i2fglE4vqirp
	 kYiBkca0rQjZADZQJIK7MbqdVqNDzVtpvACjuVyi+12mTgPwmp3/fGVK9nYgIDPUU1jra
	 hTsRK+OfRdgakYicF1ebM6WQXQodJYQat/gRkdhi1bM5H0QKkDrYZdPuiW/cIYS5vpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CD841F01563;
	Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235888;
	bh=tYWLZNn8P81FNEQNnp7IyQe80L1DbqkcK5F786IGN0I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=f6/Bi9oUv+z9o+X8Op3OQdfaMl1SUu2iEac2bcay4J9URYVEmObwekgE7fRm23Z/k
	 ny4yGMPD3Y0guMSxGwOJVJvBB745PUZ0QaHbwMJ5JWbtqoSk09jd1F5Dsq+r+NvgYU
	 6W+mtcRA9MMb3YncE4vyLwOs++PIPp9fz84B9JfaQ0vPz9C+hDYce4lVZPsJ9fg6uK
	 uTsXhiy01YUUCiJYa+cxmDPauXwpLyWL+1hmUCdobSfaObK7HELkWPn3ZPG4Lx0VPW
	 rnd+p409V8Wctfl30vCHju/I0tW9OXmcuQNk07gPdnF/iqJmN0egNhAOXbegu/FqTm
	 rwutxGj4iLUcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA11653A68;
	Mon, 14 Dec 2026 08:11:26 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH v3 0/3] spi: dw: add Ambarella CV75 quirks
Date: Mon, 14 Dec 2026 16:11:23 +0800
Message-Id: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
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
X-B4-Tracking: v=1; b=H4sIAKukH2sC/12NTQ7CIBgFr2JYi4EPqNSV9zAuKAWL6V+gEk3Tu
 wvtwsblJG/mzSgY70xAl8OMvIkuuKFPwI4HpBvVPwx2dWIEBApKgWMdzwKH0WFbGFFzzSpQFKX
 56I117zV1u28cXtXT6Cn7edG4MA3+s35FmndbFoj8ZSPFBFvOhZWkJLoQV9VVypu2VSc9dCinI
 +xkSnYyJFkqqMtSSQaU/cvLsnwBCR7WO/MAAAA=
X-Change-ID: 20261124-cv75-spi-f6e5d4c3b2a1
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235885; l=2851;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=gkZdUVjExzB4Q5y8jpLzD0sfry8WdLNG2TOK5xfSxEE=;
 b=hnwG0I4pqqSSA8WpjjGfWyWy3z2rnMBBq6o9ddfFhmA6XFOz4OzfCTKFxxs1Q7vYlWNV84Unb
 oHkskRt5jbsB095y/BIpBW+wQfEWtwe3bwdsLLuipPqQHiFcSV5AdDM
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

- IMR[10:8] are Ambarella-only and reset unmasked. Bit 9
  (transfer_done) is master only and has no handler in spi-dw; if
  left at its reset value the IRQ line stays asserted.
- TXFTLR does not support the generic FIFO-depth probe; the FIFO is
  32 entries.
- 0x50/0x54 are not DMATDLR/DMARDLR.
- CTRLR0[17] is a residue-flush bit: it asserts the RX DMA request
  when a transfer ends below the RX threshold, and is inert without
  DMA.

This series handles PIO only: write IMR to 0 in dw_spi_reset_chip()
so those bits cannot assert the IRQ line, and set fifo_len=32 in
->init(). DMA, and with it CTRLR0[17], is left for a later change
once an Ambarella DMA engine is available.

The spi0 DT node and CV75_GCLK_SSI clock stay out of this series.

Tested on the CV75 EVK with CONFIG_SPI_DESIGNWARE=y,
CONFIG_SPI_DW_MMIO=y and spidev, MOSI shorted to MISO
(linux-next 20261204).

Changes in v3:
- write IMR to 0 in dw_spi_reset_chip() instead of a CV75 hook. (Mark)
- drop the Ambarella resume hook; the quirk only sets fifo_len.
- drop Conor's Acked-by: it was for the v1 fallback binding, and v2
  made the compatible standalone. Please re-ack if it looks right.
- Link to v2: https://lore.kernel.org/all/20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com/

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
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Long Zhao <zl020895@163.com>
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (3):
      dt-bindings: spi: add ambarella,cv75-spi
      spi: dw: mask the whole IMR on reset
      spi: dw: add Ambarella CV75 quirks

 Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml |  2 ++
 drivers/spi/spi-dw-mmio.c                                  | 13 +++++++++++++
 drivers/spi/spi-dw.h                                       |  2 +-
 3 files changed, 16 insertions(+), 1 deletion(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261124-cv75-spi-f6e5d4c3b2a1

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


