Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128031;
	b=UHnLTcDhFO0EsVBIEqJtMO4xamIi0kIlO72htDDKcgU3GxUjPLuc2V3hN/Ff8Qr0eRtI
	 SOMImWETDOPsLtpL4mYvLaUQEbr2q+i036K9IIwPMmjv/vU6WA7w2lf08xi6G9sic/5qe
	 3pbqubehykzrb2fspDhEAQSdjmFOVyi7MMYdU/nzTw49ADF9tEogVkMFtNthbpedaaxi5
	 j670z8wQeDoLi9s0gcwSUd5UlW56hFWa459bQX1skRgdJhP/f6aFFB3a7ljVoj0TvLLbz
	 1BiUiZIPFQzh2a7HgYytI2vnRRqyoLJtHmyApzqW7vYP5sowcxW7KcHNxTAYdVWLl5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128031;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kdFeUPD7Zog8ntePvqfax7Gk0m4K5OnpsCfMoM3CE1k=;
	b=igvDMd67g4tbiLbnN1ATDt6yAvsUKj2BilVEribMeU2AIJ6VHBtxOYjZldkROVLy4M5l
	 L2Iq6CHCBIYw/iJ5grSAe6nn7ptJxQaCXzhRJvfLMHqxhb/mBtafiBva8LFnBh3ytcgjp
	 IGRWs92/Iini5/MvitbrwfwCAF32sAk4sEynssADilcUzQD8u+xKramFaVEpvTROGYEc/
	 of+nIcAW29U5hrxbW2gD0gNrl6YjgEZfBygX1fJeZA4qRxyNP5ntn90xT0HjWX5+zNWmG
	 IxK0HgnU2xtM5s6Jaj56HmymNNXjlzDcS500MUMYQCHmp3nY41ZlOZj5/UlqE/tHNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZUd5uXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B86606A327;
	Tue,  1 Dec 2026 12:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZUd5uXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3B61F0089A;
	Tue,  1 Dec 2026 12:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128031;
	bh=kdFeUPD7Zog8ntePvqfax7Gk0m4K5OnpsCfMoM3CE1k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CZUd5uXbqo1vjHA1E4ED2B2gypFZkAk1dV28S1LB2QfGTbMlBigeIupRqYIsbHXjG
	 P707aw4yBwV/kEktrkpHtg2pH8t/hz0mFVzHpVX4lV/aLxmb5Hlr0gGYOWJ0zqdCTa
	 J6Z0kRgdBWJbbZnKOMEh+MTpyV5zadMgqxR7ZlqCkfkuey/RcMcsaX8F3vRjGwCklC
	 HNfrbu4XkjZvHrXgmZ/53pOLXVPOBQual4VN9lgAkRm0C47uku/V5bSbf2cLc0m1bf
	 seJjuZHUnQ4J/PCDchMEEfrF9jQFIk4tRQOXrjDFNgQljX4/2qDdSgyZ+xbugjJVnC
	 9DWPqdPqYlPxQ==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: andrew@codeconstruct.com.au, avifishman70@gmail.com, 
 tmaimon77@gmail.com, tali.perry1@gmail.com, venture@google.com, 
 yuenn@google.com, benjaminfair@google.com, linux-spi@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130133643.86108-1-hppiscas@163.com>
References: <20261130133643.86108-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: npcm-fiu: select REGMAP_MMIO
Message-Id: <179606393326.253439.9447377559776405647.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:38:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1080; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WdsxszjW67grmxgTDzlqvOpaSXKG8fI57MMbVK5KEbo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59kov9Vn3jd+5Y0d1S1jqrY3akmeU/p00FrCWvNbGs
 KuXYf7zjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyEYxHDP8WJZ1qP7PJZvqpg
 jk7NyYW+jd82B2adWMcfbbA8u+9T7zGGv5J5tXxWxT8MOcQcu5/ujmnn5cib9paPZ5OG/PlfjpW
 ijAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:36:43 +0800, Pengpeng Hou wrote:
> spi: npcm-fiu: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: npcm-fiu: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/fc8786328c96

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

