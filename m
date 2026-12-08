Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721525;
	b=QzIv683lJAkNIOWheLOHPL/oNRNzlnqskfxNLN35VytoSw97/1VjxHTLtKeQ1QSiDDuj
	 KaCNHfbGTqUfNz7jf1vzL2aQ/uskhCB3tGq0XxPtDbIK6SgX+7lBoRu5L8TTiare0rQVO
	 q4oOsznNBcdDwKDkW86yegKdfLZDxP3rGly2yQJ2cs6EbAPM1xy5RAGFRPWuJyN2SH7ls
	 +AZyd/j9ZavN78NXo4FVryuCXjXTmcfoBenZdypXB1h4lsDNrbbby+gD//LeTX8x7TNE2
	 EudlcTKRMlqsbQksqOC19Q5HTT2zuN7xMg0KKghWtmgJiRk/2CwJ/RxodSvepwHa7Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721525;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lTXwEi9ab3/vMnT2EDLbox6JkNlmuoDQQmC2MKRc1U4=;
	b=snNo4P66HjK54yrqVX2SJW3RwBvvwCcNsi1t47LmhUMNI05EWJlIMV6UAs9Skasaa3Gn
	 4HCMb3h2B5jay1STXTYLMsM3ibYJL7N3XQpKuwjQQDMLqRLAPoPbmwV6rwMM1tZR7XTX4
	 VHActDBogc1AXnbSxfUanVfaHOIAps2bXRjLRr65+4VPyzFe2Ry6STQmejeI8p/EWKdfu
	 mgnvZkLtjaLHRwOZQ+FQultbcT+5XE050RUkUw8JZZ9Xs10hOnHri0nfhRXP0DBUknR54
	 94xSQq7c0Iv7Uk5k8f7fQ4iEGuGvIzUkYMXBbcU6ExWH9li8H2TVYk4JDsYeDHof1nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVdPJxQ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDCB606A32D;
	Tue,  8 Dec 2026 09:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVdPJxQ4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796721525;
	b=YTuM9MBxh21ncXBl1YZN+vElknF3zhWFxtMN1IZJMEu6hTcFZ7ACcm4PZOYX2AR2PWZr
	 KQAzprLAnVDdYI/mQC/TepT5c3BJRIOnwlpMFF2Ke5J7BSjF6uS2wNIjxrzfuJU8PLHLh
	 gnVW4mM4bhBLT2yVy91neMHB9AKmLvLQvJc9wTgaHCm2qVFQ96SVP1AoevBG49tSxgXXC
	 +mwePf+3+R4Ef3b4g4sI//2QFjXrMa6Kb4piA22bFweTrP2TZgBy37gOAPXPsiVK1PUg1
	 V66Yhkrlnq4+uLGt5N6HaqLYeqja1IKuIgHnLyCybUjTV8uW9cMQK7Lf9f7Xar/AlyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796721525;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lTXwEi9ab3/vMnT2EDLbox6JkNlmuoDQQmC2MKRc1U4=;
	b=Evz/57SRlRvitpdAcWpv0oazrrSGBH6bLCQHvLkFMJ8mT7Dj6CkhBFZiUWsGyhJ6KUt4
	 ebN2I5rgQxil5MsWMtyN/Qqz3OQfpywx3qTGdDiKYK3Gi2znNLCDgtAXZgz98pSw/d5ec
	 yQ/WYAvDdDpFcfhyEys7jHiVRGus8CcDy9W/Viswk2+X+Gw64nwW6JoZxAu8oiREKyZ0R
	 0s3hJ2LlwPKwIAYkHJpgGyV16qjbYfAhlFvl1Nodz1DZYWzrJaBTVilzU2KjejVzT8r4k
	 j8VVNLvTh6J+3d0RfOk7MWeewZ8Q72L6msw6/7NIGZBGSa2Fwohlk0qsAx+vmNBAquw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 542121F0092B;
	Tue,  8 Dec 2026 09:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721524;
	bh=lTXwEi9ab3/vMnT2EDLbox6JkNlmuoDQQmC2MKRc1U4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QVdPJxQ4l8XtiPlU/6ZehmTaCE8MPL5vgMj1cLUwRYI1DxHLjC6P/u9Kr2nD7lIlx
	 r/6+FurzEta5nTXioEGGeiLob3v6LZctl8tir1acaMNsGC2da5EnHUv5WCgPu7kZQM
	 IppRQ5tjdWGerG74NTR1DZPwssTLzAH3Q7BikXOmgzERpynZjpiSmHDNndGrp6po4A
	 QgXGyzm3HESbqJ7ZHXutWEbcpB35PYDTc+QHVTL7+/Hdlvs/JLKVdu+Q41pK4rr7nS
	 4Bm3Be2a+TzMSfH+PsBq5/U1G6h5jmPZNDkaJo6ZIPlueh3PTtChDtOJsdkc+pCL3h
	 s7qHjSWJFXv2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C32DE51249;
	Tue,  8 Dec 2026 09:18:43 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH 0/2] spi: dw: add Ambarella CV75 quirks
Date: Tue, 08 Dec 2026 17:18:24 +0800
Message-Id: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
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
X-B4-Tracking: v=1; b=H4sIAGDLF2sC/yWNQQ5AMBBFryKz1kSrJXEVsaAGY4F0ECK9u5blS
 95//wFGR8hQJQ84PIlpXQLINAE7tcuIgvrAoDJVSKm0sGdpBG8khgJNr23eqVZC0DeHA11fqm5
 +5qOb0e5xH42JeF/dHb+89y+Dy5HCewAAAA==
X-Change-ID: 20261124-cv75-spi-f6e5d4c3b2a1
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796721522; l=1805;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=eX6glKDgzH3Q5hWouwY4Tp5sv9ZQCisDTendXHft5Xo=;
 b=XuHS58Chj6HupKLBnynypQ0Ncj/5Uc8LhfQMHBoyK7WsND21NcXxg9nGjGS3L7wZbt2xSt9CY
 OoujKZfoq/0ABA3GGwZtztSAVkqYQxw/xu03+OVrzPW6enLKKtKTOBU
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
DesignWare licensed block. At the register level it is close enough
to DW APB SSI that a full custom SPI driver is unnecessary: reuse
spi-dw with small platform quirks.

Quirks:
- CTRLR0 bit 17 residue flush
- IMR[10:8] reset-unmasked; write IMR=0 (mask_intr(0xff) is not enough)
- TXFTLR is 7-bit while FIFO depth is 32; hard-code fifo_len

DMA support is left for a later change once an Ambarella DMA engine
is available (0x50/0x54 are not DMATDLR/DMARDLR on this IP).

Please take this series through the SPI tree. The CV75 SoC is already
in linux-next; this series documents ambarella,cv75-spi and adds the
matching spi-dw quirks. The spi0 DT node and CV75_GCLK_SSI clock stay
out of this series.

The ambarella vendor prefix is already in linux-next.

Tested on the CV75 EVK via the local cv75-mix branch with
CONFIG_SPI_DESIGNWARE=y, CONFIG_SPI_DW_MMIO=y and spidev.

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

 .../devicetree/bindings/spi/snps,dw-apb-ssi.yaml     |  1 +
 drivers/spi/spi-dw-core.c                            | 20 +++++++++++++++++++-
 drivers/spi/spi-dw-mmio.c                            | 16 ++++++++++++++++
 drivers/spi/spi-dw.h                                 |  3 +++
 4 files changed, 39 insertions(+), 1 deletion(-)
---
base-commit: 34cf6dafc47441dfb6b356a095b89c3585a93714
change-id: 20261124-cv75-spi-f6e5d4c3b2a1

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


