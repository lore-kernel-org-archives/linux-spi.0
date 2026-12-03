Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289084;
	b=j4spUpydgJrQm8JMPgzLnOpRinzjzB+1wqu9U41Zi7Mo3hl1sJ0c5+cpTB4eFy59brJ4
	 mivYXdbxYmXn2g0gz5PJT4Fert9KxilHd7hbx2v+pPBRBPKakhFPFNDKDg4lpI5wVIaSU
	 hPKpoQ3sjDRchfj+CmzHmpB6QMrcAgJaEmxrYIQLHXSOy/1P958qBtxu4qvdmUy1U+aLP
	 593zR9fQfHjctGnuvt5yNaXkaw2g4TSU2UlaRbqoZmzM2HNfyS1eZ7syZsN8eghvM3TkR
	 YoUZKjgCWKNmXdlTdTdM8SnbPZG2bJEr4DktOlIg+DGtOfUKHKuGcbcX6/C7fb+hAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289084;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=4hQqa3pqbobyqiplvY50H7nVJTAslpPgH+7v/zq6qWE=;
	b=uPj1sdJreviS+chHaUB5CR35vn/ni/FNsyiCjwp6GjPJkNtKvfGSJuwesX0S6dII9HBV
	 RMdaBCGSKWzqVE/wPq1vGwUvDI4Rqmn+GosPMDHeR0d7cOW0kHnncXU9k0K/ZhJoxMeWh
	 y4u0PCMhIyZ8Gg5uzxiyPjby43GfupIhiXzjOs4dzYyH9Oh+76SG84+DZtQYgI4x9Qro/
	 ck4k7nJQOJ0My2SCLi5nnCsyAwtZvWnS0SVU1Pyjvnbf79edylfqYK5rC9nAnZqTMtrUK
	 uixc6XfQe7AXEI8malCPoTf0vZmBp1jn+xw4CXCRoovbvgMIyVB61HKe1UvQtfKXDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="rjFb/GIk";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3451606A322;
	Thu,  3 Dec 2026 09:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3451606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rjFb/GIk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 52FC7C2AC55;
	Thu,  3 Dec 2026 09:11:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E7F54604ED;
	Thu,  3 Dec 2026 09:11:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0935811EA179A;
	Thu, 03 Dec 2026 10:11:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289081; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=4hQqa3pqbobyqiplvY50H7nVJTAslpPgH+7v/zq6qWE=;
	b=rjFb/GIkC13uamGRAp2Q32lw87qV/0fOSM/xyhxEwi32GQXJtSoGWGzfelJkW2uAyDGjrC
	8Jy2lgl426OSykxImXwC5MImSiyumeqwKfdrTyP9Ylopaqt3bFGKGYJ3y0/co+wtMfq8cx
	OfgybD15tdZDoakForGgUT3pfPzzCA7gUrS6Wywu0S5ORo9asAAJTML9FDBXgbeIqwGUab
	Yc43g0Mnyir6y/1EBmzXnohL2uZ4daIz9Sg2DBJSg5LlGN2cHG6UjYot/MO4JAqyt9pzUV
	43pR4bIum3kA9il/SocO0dOVxn8fe8upJLMM7ssyouXj2X20ZNtj/Xp2uwcGsw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v6 0/4] spi: cadence-xspi: Add support for panic mem writes
Date: Thu,  3 Dec 2026 10:11:08 +0100
Message-ID: <20261203091112.9449-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Mark,

Here is the v6 of my patchset that updates the cadence-xspi driver to
add support for panic mem writes to a memory partition configured as
pstore.

I just addressed a few issues spotted by Sashiko. I think it should pass
the automated review now (famous last words).

Changelog in v6:

- [1/4]:
  - Return SDMA transfer error after cleaning the IRQ flag, and also
    clear the CDNS_XSPI_SDMA_ERROR IRQ flag.

- [3/4]:
  - Move check on SDMA transfer length outside the 'use_dma' branch
    in cdns_xspi_sdma_handle()

Cheers,
-Paul

Tanmay Jagdale (4):
  spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
  spi: cadence-xspi: Add irq-less support
  spi: cadence-xspi: Add support for panic writes
  spi: dt-bindings: cadence: Make XSPI's IRQ line optional

 .../devicetree/bindings/spi/cdns,xspi.yaml    |   1 -
 drivers/spi/spi-cadence-xspi.c                | 126 +++++++++++-------
 2 files changed, 77 insertions(+), 50 deletions(-)

-- 
2.47.3

