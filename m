Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429771;
	b=kO+8+6M706jBF2rgydINp87spptet2HJZAIBSE4wfnSQs5LoQe+40XmONyvMsFnn+ZIA
	 w4EBqo/tKj3ePmAp7/H5UoyL0ERgQdRF4A/LHib6lakPesrXE7K+/BhK+4T1pXubm3Fj/
	 361lzgW+iQaGCRbbEJfGUq6XEAWGkMoe5XBMO9AYsoXYcvJfqy6NSzzfgobTrcvgVYaEG
	 FoLPrNf+Y6qYKaFkhMunLXSuHd9o5eLEdi7KHb20M2HbfmuQ7RJrE/kUsuNiITLdUzvoh
	 9v2f+RWCjn+5VL4FLHGVqSR0ZJaRXQg6V/ztkuoygsmoMdxgy7ZENPyj6t7lV2KISng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429771;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=7yCboxF1NpzoPFSebfwDIBn+zcX+ZZGyMELfAOAVHTE=;
	b=r3IFyK6y/G+/ZTU5/CFXBL9XsAshYnSRlodHxuQiPCTFc/DT1ffmDK7dgjiy9zpQnbjN
	 yraj8iCQjUzS+mgxcNo+h2lXCwlE451/VD9xAoxW9CnUPdhgeN57Tu0rSILWutilRy30w
	 Eh0rTn3g6acvQETMUaOumpFvzYIXCWLvtjXGnTfurFTNQGSDOYlRc4wsDtklrg9gzSwUl
	 99eJ7GAYUBSPL5Za3RM5cpQMiOZvnh2gIGT6LvxD0H9JyLRlsbX7hpU35cqO7C0YPNAif
	 AvHXAXy+DFckpT9+aDFKQYLro4JeRIrlMvWqfb61z5qC15g1jC+ERfeSMSB0AHFXciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1ekMEve7;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA55606A321;
	Wed, 16 Dec 2026 14:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA55606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1ekMEve7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 965141A1ADC;
	Wed, 16 Dec 2026 14:02:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 613A560887;
	Wed, 16 Dec 2026 14:02:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A6C5103C11F1;
	Wed, 16 Dec 2026 15:02:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429764; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=7yCboxF1NpzoPFSebfwDIBn+zcX+ZZGyMELfAOAVHTE=;
	b=1ekMEve7JNpKUlUiDB9ke5vc/gELNGp4f70cvB5+0t45kAifiREPEYH1YRU0/T1S3A4ujn
	mlWYUWGUilCLizgJrQyEY4C4zv1mgGJtSD+LfUBPvFI0+vFvOPLlhRkCyX2AXaOb3vALxj
	G09WXbwiHyL0pf1F5S17cG045NCKzqq2foXOABE0aAwCD1zVjMVpWTZc5AwwyCxMXHZq/E
	e2a3suLoQg9wyiLItc3bCBf8gTIb1MtZ1U1BQ27tQ3xeb9UkznAUV5krbucIGcMZ+PA3se
	xclUMSPElgq9LSWCmLoA+sD3zLN8fGxBi4ycwqc42xsOWYJ1NtUHhQvcedHj5w==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH 0/5] spi: add support for the Metanoia MT2824 SPI
 controllers
Date: Wed, 16 Dec 2026 15:02:20 +0100
Message-Id: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOyZImsC/yXMSQqAMAxA0atI1hbaIE5XERe1Ro3gQKMiiHe36
 vIt/r9AyDMJlNEFng4WXuYAE0fgBjv3pLgNBtSYGmMKNW2YY6JkZZVYbXPMMt2ggxCsnjo+v1l
 V/5a9Gclt7wHu+wHUxMnpbgAAAA==
X-Change-ID: 20261119-mt2824-spi-4a0a82770b2c
To: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

This series adds support for the ATCSPI200 SPI controllers found in the
Metanoia MT2824 SoC. The SoC integrates nine ATCSPI200 instances: one
QSPI and eight SPI controllers. This series uses the controllers in PIO
mode for now.

A previous version of these patches was posted as part of a larger
series introducing support for the MT2824 as a whole [1]. Following
review, it is now split per subsystem to keep each series focused and to
avoid the large CC list.

The device tree binding adds a dedicated metanoia,mt2824-spi compatible
instead of using andestech,ae350-spi as a fallback. The MT2824 integrates
the same ATCSPI200 controller, but its integration differs: not all
instances have DMA channels wired, and the controller registers sit
behind a platform (bus) clock gate, so software matching the ae350
fallback would not operate it correctly.

For metanoia,mt2824-spi only, the binding makes the DMA channels and the
controller interrupt optional and requires two clocks, the functional
"spi_ref" and the platform "pclk", along with clock-names. DMA support is
optional in the ATCSPI200 controller, and internal discussion with
Metanoia and Andestech confirmed it is not mandatory on every instance;
the MT2824 does not use DMA today, and DMA support for its QSPI
controller will be added once DMA support for the SoC is finalized.

The andestech,ae350-spi and andestech,qilai-spi compatibles keep their
existing requirements: the DMA channel pair and a single clock, with no
interrupt or clock-names, to preserve their existing ABI.

The driver gains an optional interrupt path for PIO transfers: when the
controller IRQ is wired, the FIFOs and the end of transfer are serviced
from the handler, with a fallback to polling when no IRQ is available.

The interrupt support was reworked to address the review of the previous
version: the transmit interrupt is now enabled only when words remain
after the initial FIFO fill, and the interrupt status is acknowledged
only for the bits the driver services instead of clearing all status
bits. The RX overrun and TX underrun interrupts are target-mode only
and are intentionally not serviced.

The driver now matches the metanoia,mt2824-spi compatible, and also
fetches and enables the optional "pclk" platform clock, which the MT2824
wires to its CFG bus gate.

The series also brings a small build fix to select REGMAP_MMIO, as the
driver uses regmap mmio functions.

The series uses the "metanoia" vendor prefix and references ARCH_METANOIA,
both added by the upcoming SoC DTS series. A branch holding these
prerequisites is available at [2].

A branch with the series is available at [3].

The series is based on v7.4-rc1.

[1]: https://lore.kernel.org/all/20261106-mt2824-v1-0-86087eaf5af4@bootlin.com/
[2]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-prereq
[3]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-spi

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
Benoît Monin (5):
      spi: dt-bindings: andestech,ae350-spi: add Metanoia MT2824
      spi: atcspi200: add missing REGMAP_MMIO dependency
      spi: atcspi200: add optional interrupt support
      spi: atcspi200: add optional platform clock
      spi: atcspi200: add Metanoia MT2824 support

 .../bindings/spi/andestech,ae350-spi.yaml          |  40 ++-
 drivers/spi/Kconfig                                |   3 +-
 drivers/spi/spi-atcspi200.c                        | 270 ++++++++++++++++++++-
 3 files changed, 299 insertions(+), 14 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261119-mt2824-spi-4a0a82770b2c

Best regards,
--  
Benoît Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

