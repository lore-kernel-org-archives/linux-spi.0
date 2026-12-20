Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769744;
	b=dO/WhQpWk7rQiS8zxK9Eq2mHxFBRAHBzNbQIQgYZkieit/L33hN672SaRIV/fYtAXJst
	 VEdt82jVFiqhHmkeZqvWHDg3Mq3XgsWtYAt4gSwrBzrpWDAH5sBj9FyOFmmfeb+Dgqk4I
	 Q7e0LkvePE1T1p9LLgvWvOzlbq5YgeCyqABtZNsC/SXa4sY2Xl0bqDRIko1MzNhXYX7B9
	 pDQkoV0W92+cLI+P+x6NK//Mm2FC05mSwFIPmyD8pCRHqvo99IShyKMXalpAN5BjKOJ8/
	 Rng2LCv6XF6COyOa3mj4g6PglPcYaHK1fyeLK7E4uEx7DfZh5tMGCZzMNV1rBG+N3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769744;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id;
	bh=aMJ6FzErBU+NFX1W4PY1HBDwk0k68oeXakSL1g5XdCM=;
	b=RKFiHyGC6srPDHuikwzEwttvxTmMLG8LDJKxhzLFdAG+hlPtVFYfHM4WlQARg3rIThx5
	 BkxMmMB1jeYwnrT4mhnmizrdf441LReKf07ACdiX6ZhaTvFQhka+lJf1kcLImPGR2AYzD
	 Heu2JydQByTWz4xgsCPWhq2BjoL7aBrO7LFfT1B+85pFKCBmUOX0ExGXJIHOSyzQ7NrYa
	 jfAr4htmFWQmgr6DHN1ei8hMBwobXXyLKH8wFuTTtvB2r8BxT38vSuS0I++17Z31G5Ss5
	 bXlgcaUSDrk/hkHzFxlZczTJqZ49L/PETT9i2I6tRALk2VVAU53TJ0KrfHfzIJt8CEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXUmiRsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB15606A31A;
	Sun, 20 Dec 2026 12:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXUmiRsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BE51F000D9;
	Sun, 20 Dec 2026 12:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797769744;
	bh=aMJ6FzErBU+NFX1W4PY1HBDwk0k68oeXakSL1g5XdCM=;
	h=From:To:Cc:Subject:Date;
	b=iXUmiRscLrBHyzGLoxSqDrMOzdumcQsnuI+sA1CQuMac0pPg9OPcPkw56YEGQHYt1
	 uHPLzm9/5DDgjk5xWrBP5/hJYkuFIBy1WtX2wxp7IFIU9yR6AfrgiG+fC100Y063xf
	 3aB/q5f9bW/9qpgLIMhfdSYpiQtxGZjCawU9Vb6JaJRqbLp4UrOpLhwiDdTWcboMXS
	 VQnOHm/vcpcexR2yRL65DEEhJLLX2b9BtDoCJMNaIFLQV+U+SDO9yk9+HxPH1k+ouu
	 07o9oGajVHVmPDSs4N/uQu9blFgdnWxsjhSiwOqmWiFZDZlOYemx4ZCMo4QgXQvx6o
	 hFqdeg03+CFSA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id E219839939DB; Sun, 20 Dec 2026 12:29:00 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] SPI fixes for v7.4-rc7
Date: Sun, 20 Dec 2026 12:26:47 +0000
Message-Id: <20261220122900.E219839939DB@traversing.sirena.org.uk>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc7

for you to fetch changes up to 2b28314c89e8313efe515babcfa437dc804809bd:

  spi: omap2-mcspi: align the K3 DMA transfer limit (2026-12-14 16:17:46 +0000)

----------------------------------------------------------------
spi: Fix for v7.4

One last fix for v7.4, for an issue with transfers not a multiple of 4
bytes not dealing with the end of transfer properly seen on actual
hardware.

----------------------------------------------------------------
Markus Klotzbuecher (1):
      spi: omap2-mcspi: align the K3 DMA transfer limit

 drivers/spi/spi-omap2-mcspi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
