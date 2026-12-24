Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155436;
	b=m1D2dI6xhM6tY4HO9WAVqjjgayNSlU58ypFQ+MPsg+CH3tJ1Yzga0cau+3Icw5R1YjQn
	 mKFwYKQsv6RO/wRsTawCHHIUvOFDz5Jiao88KgsV1ydEK3REjhmFDklfz2bTTqNfB13Y3
	 ej0hUB4rRt1MoFEAaTSmsToJHyYbJK5A9IuTNyHpgLEYCt4qg634cc0p1KgSMWD05ZoOo
	 Q1YdjS7SFsKb1qbo7g7NlQHpAjmsNh7a32ki+TfsHPRCBEurt1Bi2caeJXsmIs/uZqh4J
	 JvHiYLjdUM/jG54GYeH7Ptd+8x6ajGUjzNMFxoQabMXxvdVoeNiL2NZPT+xf27e8gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155436;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=fXlyWcwzZzlUiL2o7jRlDleKeBrAuNuR1UE03//Lyn8=;
	b=uII9LeTtu9mhYtiLJ0Zq2N2+qY7eNRshpZyYO3Oq45K8XVpcmNlVKLFi9jh06+Ggm01e
	 5qE6Mjxgd5+/7CNWR/v/04ASdEDGvbRyqmjquI+YrzAbG/1La3X+z7XOgpxkf3MNQHPnG
	 C4Yd+uRSsg/hQ1+27G/0Lx3GIaqF6tT8jkjsCJ8tM4FankgWKin1FjnOS1+U20rYLModI
	 wQXxsoRcBnpTgzoZVkSr+5/wisFBNNkrlQVjW0Yi0ZrC2SdtKBLKtGxqK4Y92/0Qqqh93
	 AyMKC5XGgrshxxJN2uGeU4y2cSsMWcPdq735049pSwTp34wpVbMHJE51A1XdpU2OqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQIiTB5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513D7606A327
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQIiTB5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1DA1F000E4;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155436;
	bh=fXlyWcwzZzlUiL2o7jRlDleKeBrAuNuR1UE03//Lyn8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iQIiTB5dWLQ84coAycETVce0bfB0irIjbfqXugm4saMqKHrBemaDndpFt/2xVM+hu
	 +nFgm1eTxYfnLj2g3tigRSJgkAcuyg2SonxMsst3tguco1+zFKkBrgHm3IaA0/PK1W
	 fPh3hJmLR0ylGSPu02adup4MEUpAcfByNW7NvjAsF5rTFDDOGxX5yFHL7TQS1sqh+B
	 mp6ZReJ1XrPsIkeSw0lejnowpqmGRTOfXoJ4hXKharR1ksgMPZ2yiM7fV7WIVeeOw5
	 +IMTah9JmGgpHWMGwKUQKmv2aLN5RNBQhVkxNO4n7wIQtg9q8S24o2qT3pJpbj+CNY
	 SJMARCOxL8nHg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 581843E69298;
	Thu, 24 Dec 2026 23:37:14 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>, Wendi Mao <maowendi230@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
Subject: Re: [PATCH 0/2] spi: rockchip: Preset mode polarity before
 asserting chip select
Message-Id: <179811694025.962067.13158704849032751454.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:55:40 +0000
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

On Wed, 23 Dec 2026 20:01:14 +0800, Wendi Mao wrote:
> spi: rockchip: Preset mode polarity before asserting chip select
> 
> This two-patch series ensures CPOL/CPHA and native SPI_CS_HIGH
> (CR0_SOI) are programmed into ROCKCHIP_SPI_CTRLR0 before chip select
> is asserted in both the normal and atomic host transfer paths of
> drivers/spi/spi-rockchip.c:
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
      https://git.kernel.org/broonie/spi/c/2a369109a0fb
[2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers
      https://git.kernel.org/broonie/spi/c/1854e6ff2326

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

