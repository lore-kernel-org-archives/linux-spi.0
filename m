Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647209;
	b=NHP/ioGbu5EOQ1w+n6GYo4yco/1FVXtDY45t+Goc2zliyr3RunEeT+uDvgpl2h7Rv42J
	 gSbW36clqS4jwAJue27ZlAx9ZRsm0Ddor6fFqBtagyH0Jfxxf+hris1smPPnLLvaFI0Oa
	 BEC9aB8r6sdyfhuBsZ0H5Yv4ANJJbfiKJ05kzcs8mSRm6QSh8BV9eN1lNxteKqMgtz5N6
	 LmDlF2w6HrmgDu/aQxjpcF7sfY/S+JW83yXliCDFJeXAWFxWN/m4xShl8D40ciFISTwbA
	 q4VX9rME76Oi8ZUEDlK0A7+HOWJX0vwDrwtkxVlPCrQaZW6p9Kja7wk/BNzg0LvRbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=FljVNf8s/LPY6h2RC2Y08iTp9QhHzHmT2Vlq7T4ajOQ=;
	b=sKgenytvy/7zdsS4xWoibfolX/LDv6CUGacCvqZ7+U8ckWKj2cqc2QlVzd3AXH+ktyUL
	 OZmUneOX1HW4aF2ea0hjSrnbuDUQkEUl4YO7gdvqLqiCU1Ma0dZKtUuyCqA1oNt61Sswp
	 p/37HwLK7jIYB6Nrli3tGei41kS8xSZjUBU39MzE/KyiSxU98Ud1qrW5lfMjIGxs9PH+E
	 wRFynfwxH5tCEYDp4xhh5du4cqRO2DEByjhi5VFV3K6myxNB4EhZxggUwqKQDOT9pinsZ
	 Pd8+lBG6wc43BAQdm1RwOnbWvAO3P6HHHfyW+JGgsAWfpuiY/X7I3YJYhNLREeHlQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+iOGIku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E9D606A31D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 12:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+iOGIku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18DB1F00936;
	Mon,  7 Dec 2026 12:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647208;
	bh=FljVNf8s/LPY6h2RC2Y08iTp9QhHzHmT2Vlq7T4ajOQ=;
	h=Subject:From:Date:To;
	b=n+iOGIkuRenvyo60QPtoxDpB0DD6yx5FUTdkv1ay+VvspUPUQLsROoc+6n0jx0zX5
	 7lYBWahGNoqytwdCpNmCTet0sw/JXCzM/181i0Ji8975XiY31fuilZ2DlXt636WK34
	 G13WJLWkFdox+OtWt1NEcUmmc1OywCdWVAvUhcXF6ytnrO4c89nmuj+lR2FJnb4cvt
	 of6idUpzlrtClnccxm1YygRLhAwvk15tKbeQq0XxWUlkSknzcr/Yp8oiSuVl1Labty
	 FDZ3LFeeIQOOhrKdrI1gXLENv6CTSxoXD6IQdj0R9rzuuE/3yPdYavUkVDdOZ4DUUM
	 uSh7i7NftNBqw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992493808236;
	Mon,  7 Dec 2026 12:40:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179664720723.3636363.5041689339584239968.git-patchwork-summary@kernel.org>
Date: Mon, 07 Dec 2026 12:40:07 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: Misc fixes around the dummy buswidth handling
  Submitter: Miquel Raynal <miquel.raynal@bootlin.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1223645/
  Lore link: https://lore.kernel.org/r/20261126-macronix-upstreaming-spi-driver-fixes-v1-0-ca8e924cca1b@bootlin.com
    Patches: [01/12] spi: amd: Validate the dummy buswidth
             [02/12] spi: amlogic-spifc-a1: Fix a typo in a macro
             [03/12] spi: atcspi200: Validate the dummy buswidth
             [04/12] spi: ath79: Validate the dummy buswidth
             [05/12] spi: atmel-quadspi: Drop redundant address buswidth check
             [06/12] spi: atmel-quadspi: Reject SDR address with DDR data
             [07/12] spi: atmel-quadspi: Advertise DTR for the octal controller
             [08/12] spi: hisi-sfc-v3xx: Validate the dummy buswidth
             [09/12] spi: mtk-nor: Validate the dummy buswidth
             [10/12] spi: sg2044-nor: Validate the dummy buswidth
             [11/12] spi: ti-qspi: Validate the dummy buswidth
             [12/12] spi: zynq-qspi: Validate the dummy buswidth

Patch: spi: meson-spifc: round the clock divider up
  Submitter: Igor Velkov <iav@iav.lv>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1223859/
  Lore link: https://lore.kernel.org/r/20261127-b4-meson-spifc-div-round-up-v1-1-e927ca0d0c8a@iav.lv


Total patches: 13

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


