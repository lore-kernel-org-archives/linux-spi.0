Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524632;
	b=JmstKFkzT0EvbWNJ8PQnY+uWZqeR906Eipq0fdSR5RffogM9VVKf6hyUqILk533Gw8t+
	 t57C2CtfhsKohAv7RDxHEEk8f8Z85EM3mA6h//j1JZgFfdAVvSIJ2nPgSClTrC85r0FxS
	 oSO7zxB2xCqRUl8avWLdiT9HiRLk1cbLAPoQ3xGiOGSEIb8GyY2yqANKbkxWNIpghICVS
	 0Yu5IBJcTtztdhergveSm5uxUZCbVPBku7L0CLYWSwePHFaD7FLQ7RmT8OaDUvtRJZuit
	 iStEaIqVzbVXGpZvdOY6m2C1J1g/P2HrV8JxGCdLGi/nHdCSV2bNoRnMYW1jjcNJSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524632;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=emv3A+U9dyZvGvgCSNCSdLJ2yloKzch4Gken/iHW4EQ=;
	b=iMJb5dgSUFYTbwQ7wLpmwOcvM6aYNY1RXZDGpgrQiGMkNJtotekJQz0oz4MMp1P1DlsK
	 SeACi30bofcuU7JgPQDIz10s7YdBKbVvnxjM57jOjEWVBsnkrDc3T31sIfFhU0uqKBWFJ
	 9zrAgq1YnjiFMmkrSYh1eM1yK2A4a/yus1vfS6c1O8gsdRGjeQ4gxxVY7oiKsO0UtNnmk
	 U2V/+jmmxQFP9PrNQr2g8SG2/IKU9T90SHfkfYFXiSWpiII4ZVVmfS8iDaqtCbvm3OKwh
	 yB3iK3ggDSUPcw+xNZ8G49dQopjb32fW/Rz9So6yRCBPjS34eZuf2fqx6uoLyMaLffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u5U5+hbM;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7CF606A338
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7CF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u5U5+hbM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1A59AC072A8;
	Thu, 17 Dec 2026 16:24:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 770EF60439;
	Thu, 17 Dec 2026 16:23:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CD11103C1F87;
	Thu, 17 Dec 2026 17:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524629; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=emv3A+U9dyZvGvgCSNCSdLJ2yloKzch4Gken/iHW4EQ=;
	b=u5U5+hbM2SIuIbIpYbhCrZocP+vEvHgnOBQcL05PAJEzkdiista9QMXexS6E1aeA5APY0H
	TxEkkIOwKk7ygoFJYU7DXeyKPW/AK3ocvZ+RkZzdXnKfoWNXFRrueLx4JiT2/P5gKecr/l
	2uQbqO7Z8/0enBpPF+fHnbfB1BR3/xrv1iRaEDlOI8omMspUwGqd1DqvjOIRIdDAXOAqtR
	1WgAmqqX+jofBv1z8TkVCL3zpx/r3Tzl3vhT83/dyYGNsNIxC+7rpBW+VS4Hy56H6XK81D
	0q2Wd6Ptk6Qug09cIjOZ5NNCbZfXjErRjKeddaXrtO4D0toYpSnpnW1w/KKkxw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/3] spi: ma35d1-qspi: Fix continuous reads
Date: Thu, 17 Dec 2026 17:22:52 +0100
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52NwQ6CMBAFf4X07BraAkVP/ofxUOgCm0iLLaKG8
 O8WLsajHue9ZGZmAT1hYMdkZh4nCuRsBLlLWN1p2yKQicxEKgrOeQkPspWzBu5DGD3qnmwLvZa
 54XALA0Ht7AjxMNDQEwTqUiqsNaqCRefgMc5b73yJ3FEYnX9t+Ymv67+liUMKmKdFoY3ABuWpc
 m68kt3XrmdraxIfv+DqV7+I/uygVZUriVWWfvuXZXkDCCRhQkwBAAA=
X-Change-ID: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The controller is arbitrarily limiting the size of the SPI
accesses. Patch 1 drops that limitation, which makes it suitable for
flash continuous reads.

Patch 2 is a general improvement follow-up.

Patch 3 is a proposal to step up as co-maintainer of the MA35D1 SPI
controller driver, because I do care about it at the moment and
constantly seeing it break is a bit annoying.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v3:
- Rebased on linux-spi/next
- Link to v2: https://lore.kernel.org/r/20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com

Changes in v2:
- Collect tags.
- Add a second yielding point upon 4kiB transfers through the regular
  SPI API.
- Link to v1: https://lore.kernel.org/r/20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com

---
Miquel Raynal (3):
      spi: ma35d1-qspi: Drop a pure software limitation
      spi: ma35d1-qspi: Reschedule during long PIO transfers
      MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer

 MAINTAINERS                   |  7 +++++++
 drivers/spi/spi-ma35d1-qspi.c | 23 +++++++++--------------
 2 files changed, 16 insertions(+), 14 deletions(-)
---
base-commit: 2ba66b26621dbe9fb204975cc4b6c6d5f6202bc3
change-id: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

