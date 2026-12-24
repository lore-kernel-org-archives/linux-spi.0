Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155434;
	b=GA5gm8YwLqPzCYBk7p7ZoqHt0Bno2pckqOrGLTIt1UODRz7nCIPB10NayUdYyvT9/r2K
	 uN3sjpPf74SNH4xqiCNCEEAdj3QZUI3F+aaIIcqNbS4DwsLunKPYVqUG4Pcxbeo9Y0Ikg
	 b3ew1ZsXiQ4kkdZmQVqIkKpv3hAswZW5XJbpk2usLSbi+VNjegYw2Jd+AwE3yvLQaRnZo
	 Q0CdIDGLDKbvd1qcMJ2JC0tcsAOP9bGFo0IWvem3euT6UEC963JPCivtcephS6YxZD4lF
	 Z5YAfle9cUWbE+rNx2yV07i0btukt+gkq6fYn+gye2Ro3DJrv+cgHB0tTVTN/plJC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155434;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ecNgtJVHapbOYRkjwEcLICm8dscUncMjeoPwoSoKico=;
	b=qjcs3YM+h8/FdQg0wZqRk9nL9AEpfZ92UTdX9WmXue33GKJ659rrBuVgym9c868G8dvc
	 x91ya+NyReyRG7hIRa+zsNvVnGyTkg7gUCMCbDiFHB5YLmB1cbXKL+322CIepwZKoAh87
	 kP3BnoZA4LjLOscraiZsJvs7toMEx1mcj1O+uaXNGuCuYFvgUUpAMDfHY6dtYO6pUZSTF
	 bOvPNQicxWyBwJBibWiDU8cgCVyLneeo7bO/boCfOx7qPW9aIqlPMIV3rFZXu/w6lOtgZ
	 exlZxIVft5jV5vpmWL186TQGGK+WWB7YDC9IxW+x+HLCiWjO++G8ctMl3H2PUNFMVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYkFYfIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CCE606A338;
	Thu, 24 Dec 2026 23:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYkFYfIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102241F000DA;
	Thu, 24 Dec 2026 23:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155434;
	bh=ecNgtJVHapbOYRkjwEcLICm8dscUncMjeoPwoSoKico=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mYkFYfIfqJA0etTPVulLWIzGmjKcOhDlYcJkWxTOE44w0sPDOmH0bcNk764Q5A2Zb
	 aPG74oDNHWHK3inGhoZfetLei0iYxd2cq1NHrdoguLhiHlsSvSfCEe1kw3EVDdSdSY
	 KLeaKmSjwnTdNz4rt6hC/YaXTAON86ILckvN3tEG/E1KYpQcROGBR1MqLK/7jUX3TM
	 PTe2NFQoxMnwyKtivq0wx1oYitkiMrfbUPrUqHeSjJH59XhiZTBu7XTe8fYTyDl0+M
	 LFdFQAJyT0ar+rA7dk5a3T5MkpDNu++hqv1ZNR2uWTwgpT3y5E4rKuIm76buJ2qnNE
	 D5b1OHx4GfHFg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5EC983E6927C;
	Thu, 24 Dec 2026 23:37:12 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/4] spi: msc313-qspi: Fixes for the FSP and the window
Message-Id: <179812655495.962067.4813352010292815518.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:35:54 +0000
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

On Wed, 16 Dec 2026 10:04:59 +0100, Angelo Compagnucci wrote:
> spi: msc313-qspi: Fixes for the FSP and the window
> 
> Patches 1 to 3 fix three problems I found in the MStar/SigmaStar SPI
> flash controller driver after it was applied. They were in my local
> tree, but not in the version that went in. Patch 4 drops an include that
> the driver does not need, as Uwe suggested.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/4] spi: msc313-qspi: Stop the FSP command on timeout
      https://git.kernel.org/broonie/spi/c/776919028db3
[2/4] spi: msc313-qspi: Read back the window setup before using the window
      https://git.kernel.org/broonie/spi/c/3632dfc3f959
[3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
      https://git.kernel.org/broonie/spi/c/f4027665d01f
[4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h
      https://git.kernel.org/broonie/spi/c/93c7df9dac1c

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

