Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838100;
	b=xvRzDC8Xe5peNSUnicqbTUYMX83B7O4k/Sc4/QpiNGSOeX37mmXI80yBuNi9+x1mhyZx
	 Ngif4kG9Ssp+EB/mVZyYiaAtB8waikE1azjR7HDGqNK1dH//m8nrjUh+amTEi/U2/y9Ux
	 wB0Tp+knb1+GTYMwYB41mxScWsxcQS6Ext8KRaii5Ea4l55HPk4Fi4zqtrPXePOW7EVJL
	 iZx0EOxE0yxZ0Fe57zP077k+QRp3KTAifox9LbE3C476jA3X5Gt8+i2u4QwhWy5n8405c
	 kJpHkucXbXWlrHOV2naYkJT0alHzXqgE8nGOEko15vKplS3sWi+0n8ojW2Ntno4fBRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xgezVG6sr7+4nKR3w3SIrt1l+b4o+GnJxaKEUMxnH28=;
	b=SFDBhn9aqDWOw2P44HE+2hbBK5FDNyv708A5Fx/5dTM9oviH6nQM68G4/HgemW5oPtpe
	 p/MG18yyMcoEu3sDY4t90uRtvu/LM16h/RaJyf37UWnU/UM62bbl+bNVa8l1dq6ThqUb5
	 CZWF6YP57dKn+Xpc17P0oIY5m0pklDw5x7EnO1/35Hj1BRJU3FupLHygHO2EAg8BoE5mL
	 LKGjDj5Q/Mk3XOEK9dNdYvZ1ZVTu7jVSklW6pt2i1aiukHRFf8ria2og/AIMOn2Z+8+w8
	 Gtfslqu9CCZViZ5jnXsKDsXgsJ+tmK261aALrjXnLyO5IyQ7H/r9KZB2DK8Wzc82giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwpu9ZYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91571606A684
	for <linux-spi@vger.kernel.org>; Fri,  1 Jan 2027 21:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwpu9ZYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E951F000C4;
	Fri,  1 Jan 2027 21:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838100;
	bh=xgezVG6sr7+4nKR3w3SIrt1l+b4o+GnJxaKEUMxnH28=;
	h=From:To:Cc:Subject:Date;
	b=iwpu9ZYbsqUGFDANMVHczqHja7pCHdSwcTS4g2OxHFUamxuc407VbPv4DwDDTmHUd
	 0gYni0FbxLemEMoOK4wpd3YV3xwL0juzP7LQVvD/rSp3aH3ZOMqOW4UmW5O4BKfuv4
	 8ybkWFRJpi8bHiMoq6R14hCotpGpazUA0ksIxY2qXNhBmzDZyr7OewhoyFveeb933Y
	 YFNGX7t8PymNaQuwJGeWWyMB6Z/ooHJKpk+TkYE8WaO2hkr169lRFWQZPD3aZ4G5ko
	 436baKpD2bO1jvl2yQrv/F4pk59GuRKipMS9/n3abrHzY1t+sgZfgVYwzCRU092mY1
	 ZpVnWebjSrDYw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Joseph CT Chan <josephctchan@google.com>,
	David Jander <david@protonic.nl>,
	=?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Dhruva Gole <d-gole@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-spi@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 0/5] spi: fix two problems with spi_async() in atomic context
Date: Fri,  1 Jan 2027 16:14:53 -0500
Message-ID: <20270101211458.666075-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

spi_async() can be called from an interrupt handler, but:

- On 32-bit kernels, the statistics that it updates are not safe against
  interrupts. Patches 1 and 2 fix this.

- It can allocate memory with GFP_KERNEL to optimize the message. Patch 4
  leaves this to the message pump, if the controller uses it. Patch 3
  prepares the existing KUnit test for that, and patch 5 adds new tests.

Tested with mrf24j40 on a 32-bit ARM kernel in QEMU and with KUnit on
x86_64, not on real hardware.

Sasha Levin (5):
  spi: Use the irq-safe u64_stats helpers for the statistics
  spi: spi-mem: Use the irq-safe u64_stats helpers for the statistics
  spi: Don't expect spi_async() to optimize a message in the KUnit test
  spi: Fix sleeping in atomic context in spi_async()
  spi: Test spi_async() in atomic context

 drivers/spi/spi-mem.c              |  5 ++-
 drivers/spi/spi.c                  | 72 +++++++++++++++++++++---------
 drivers/spi/tests/spi-core-kunit.c | 71 ++++++++++++++++++++++++++---
 include/linux/spi/spi.h            | 10 +++--
 4 files changed, 125 insertions(+), 33 deletions(-)


base-commit: fa4b093bf711cdc651eeeef11799977a2ea6444c
-- 
2.53.0

