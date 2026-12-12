Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117328;
	b=zDNAyVVRhc2H4TdE7iVgow3GqcgMM/y5TyIBtCwsMdYTaJDqYVn9IyZCnFhqsKFBHikZ
	 0mK9tGmo8SEzGsc7+7QMar+kBq7WY0Pf5pQKTphRmyRRNd16TXZMQWa8d+LZ7ZZZyE/dx
	 TzvgdD6SRfTfFXHrTntljsKuroEwKZcUAKBgQsjRlXOAXs3kIshhJ9c16GCogTmrddy9R
	 zebHxZMtF7OsRI20FLe8EWM2BkC/thmwAQdlctOicFCZY7oxFJ1lWpANPtLZze9bEfgZa
	 MBCy1TTCSwDQgfghJXbEMWftf2wjfXJDfwZDq9G/utLklP37elGK4E728vqgwb70E2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117328;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id;
	bh=Zj7AcnqJvXBXLzT3EGsIqhs9DGavZTWBOPpeFX9i3WY=;
	b=s+qjekctkHPNtUZoVv6hzJTTf3r6qVhmgRakV0GFbZF1YHpw+JD5O4k7QbmOCgTN3suS
	 lo/qhiN9JyummhZ6Bgmo0Mofnh2ZDq+cZaYCr/D34VuitgYxJfQKWmuhG45CRJX1B9rpD
	 mMcYrueLHgerXp/nsszTo99kWJHGpYplf5+mkZxh3SmdAO7u7xsCK3rNeyi4HjDqgRr6v
	 HJS0F546aHC8evWaNzXTTim4YwC1piDwkgFxNGTlBwTtJBOPk5JOzruVFWHmdCfGf9tco
	 W+Yr2akNvXg2SgKFrqw53Nd0wc73LwB4PfGOejCwTndhyoSBsqn2wfXRSepglP4UZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D3/0hhyl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0183F606A31A;
	Sat, 12 Dec 2026 23:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3/0hhyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66CB21F00936;
	Sat, 12 Dec 2026 23:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117327;
	bh=Zj7AcnqJvXBXLzT3EGsIqhs9DGavZTWBOPpeFX9i3WY=;
	h=From:To:Cc:Subject:Date;
	b=D3/0hhylZliqe12HQX72X/LFf2jTy62KR/QDijsfO7WDsi8Fck2SnAQrwgj6btn+M
	 wQXdDBBD6x4MJHcrzwNlziglf0icf8Uy1kdMmfyPyHn2BBQB2XLlEok1kEz/hTmIRI
	 1V7qTOvtoM5zG5uwzNstpb2vT6iBKwn62Th2MSPH7MqVTYAtB8VkCXQBO/UaVj/pIb
	 GSZvWU8WtRfXYOc1PuRqyeaNYvGdmDNdqO//agWaAgEMU5uxpd/SqzcKiKwq9n8rGG
	 go9as4JYxeCvUZBAo2HQojdc89m2GpjOP54WYDYKOszSnsf4EbMFMiGBh4nZ5ptqB3
	 3eCaLEKBQhl/Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 885E837CACEC; Sat, 12 Dec 2026 11:20:46 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] SPI fixes for v7.4-rc6
Date: Sat, 12 Dec 2026 11:19:23 +0000
Message-Id: <20261212112046.885E837CACEC@traversing.sirena.org.uk>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

The following changes since commit 5bb070e3f968b58901b5899b6a8970042ecf2882:

  spi: geni-qcom: Fix sub-byte transfer packing and length calculation (2026-11-23 19:21:12 +0000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc6

for you to fetch changes up to d59338d3f934033afa4c1ef9c28041eedae7aceb:

  spi: virtio: fix DMA alignment (2026-12-11 17:46:01 +0000)

----------------------------------------------------------------
spi: Fixes for v7.4

A few fairly standard driver specific fixes, the new virtio driver is
needing a few more fixes than usual but in a way that looks like it is
already getting relatively heavy usage rather than one that is causing
me concern.  The Qualcomm fix is a bit large but quite repetitive.

----------------------------------------------------------------
Francesco Valla (2):
      spi: virtio: fix mode bits propagation from device to driver
      spi: virtio: fix DMA alignment

Liyin Zhang (1):
      spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

 drivers/spi/spi-omap2-mcspi.c  |  7 +++++++
 drivers/spi/spi-virtio.c       | 15 ++++++++++-----
 drivers/spi/spi-zynqmp-gqspi.c |  3 ++-
 3 files changed, 19 insertions(+), 6 deletions(-)
