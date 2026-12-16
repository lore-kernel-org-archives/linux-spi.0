Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433684;
	b=CHtgK1WrAFQWhiF2SRiWYMcQOE2/2q6UmTLbDKXdmZEGbba5Mfc5dN67kEk+1osyZ3Q6
	 k2k6yNSCUjmYJrecaXCnpIqPfoGacYEG8fGuFRfLz5WJ9VyWhRmeNdRQgvl0Qqcn++4oI
	 nj6lIrGkO6+7LcHyb2O2IKCu/xMgMxcVXiF8qRB45XNsbbvLIf4H7/GDqg60KCmkTTvcm
	 PutCOl0U3zlHXI3zVlj9bbNQOGmK3bsEh3i4LEjpHvyXYq+3g9/i3FMbw7Vut4HvVmd1q
	 CBiWG+9WRn4h3mBf3fkUBBMqDPEad+NULcXUb4w6QXXwu171o+klV3PqNoayzEFMh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433684;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E8iDr0FM79CpuO5kcFEpCGQD8P7K9clRMZIKjJi7ugQ=;
	b=uoMt77yd3ENyde41pmJKDg6mdWRwnxqexN9j6COzdt1dt6dHvI0Nvb4zuQ8eu2rH9na+
	 WO/9HUkBHwpOUO3fuF5BEl7AbEpXt8U01Uhpm9ikdV+TIRDNsvYU9HlSxvzMmxvPHQov2
	 fT6OhSzyIJimjIf4dDP73fCFKsEB6/v8aZC86ViZ1oaybVYTi9TL9r9j8UM49a2snYhiu
	 ITdnG2pf7l3yuCbmxo261ogfuXPFodYug6P0WZPYXAzJGbumvFxVjiS0G7HkWGgqSmQ3k
	 TnOK7axRArkG64iBW6WToSE25pKU8NxcHySfUQFM6XesifNJWJf2fUtxigAfNooXaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBM8BqVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B980606A68C
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBM8BqVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47931F00936;
	Wed, 16 Dec 2026 15:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433684;
	bh=E8iDr0FM79CpuO5kcFEpCGQD8P7K9clRMZIKjJi7ugQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MBM8BqVQpiUGJJZJlknt0+4XJ23D8Uc+0c06h2ggZh+St/XDtTjc0fIsa7YEUTOKX
	 RAa4FdhOXd2myXjmZ0Kz23HWBcNtWALqqdYYCJxkpgryhigUoXZxt5XrTxJD5d+j5E
	 jlQMWswWFg7Nnje2OIqfCU8yXfklmGfDvJGG04EqyJXH3OSIs2qmI9bYNn7MUZQX/W
	 aTF9+nopFPC3S4dTHzo6rRhOINNjyjAQuaCankQYBorvofvKqRk4uLLDwJzJNm06Tr
	 OyFEnulzLyTT5LgCsFeJxXKk9xFa08FK2ndFLL6wKL6XL+FIBbrz/QeDBaoWE2nPZT
	 HjkfIpIW7OuvQ==
From: Mark Brown <broonie@kernel.org>
To: Srikanth Boyapally <srikanth.boyapally@amd.com>
Cc: linux-spi@vger.kernel.org, michal.simek@amd.com, git@amd.com, 
 srikanthboyapally2016@gmail.com, 
 Mohammad Zeeshan <zeeshan.mohammad2@amd.com>
In-Reply-To: <20261216-ospi_shutdown_v3-v3-1-20300d90c66b@amd.com>
References: <20261216-ospi_shutdown_v3-v3-1-20300d90c66b@amd.com>
Subject: Re: [PATCH v3] spi: cadence-quadspi: Stop controller on shutdown
Message-Id: <179742900032.5654.1845883337438797167.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:50:00 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118; i=broonie@kernel.org;
 h=from:subject:message-id; bh=q2GiZx42233DMaFtQjWDpnXgGurGxgE3jqIlG+Hgf/s=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVVgbwnnHav5+XU+Myx8y4d1rmbQn6yQdT6//sTg2Rn
 bb7mdeZjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwk4Bkjw6mITVsZN2bP173I
 nThD/uX0L5OfGcx+/5XhMlttp+29hOOMDJeYLPkmZ37gYMpLyOid++5YmOan3wd2veDr3sC3buW
 qk3wA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 14:43:05 +0530, Srikanth Boyapally wrote:
> spi: cadence-quadspi: Stop controller on shutdown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: cadence-quadspi: Stop controller on shutdown
      https://git.kernel.org/broonie/spi/c/e9f782a84084

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

