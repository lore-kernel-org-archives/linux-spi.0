Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126803;
	b=RZ0WlmUZ67V2nJqYLAYk/aTdd79cgQnnRPBX5n57hPgMKK2E8lm7C2QSIr10OTHMUlk8
	 6rxyBAVIDgszwEHcdyNaEZbUhOgsB8Y02MuxvBDQWrv0Pz2u2e8tiLwj0O4jAybGKEhAQ
	 ONrd9QoV6V0nXersX6gXISFPWTGELm1OnAtm0PSIB8VYDZX0C8jzRuagyrnLIL2vUm+hS
	 ZukzKlIff6hONYN7s7phCcvAx2xyAL7nexlmQSXKmeeu7cj7hkuzaOk/fjDr2cb24FrSK
	 QB1tT/rGNqCaCuzEbvRK/nIxUUYZO7qTyskk/vYEvmVJgNyMc2N6HV5Z29XLGKo3svQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126803;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gfTcrtZY/iJYzafmzeVkY51kGB6JInkRv3/++NVvbf4=;
	b=J8oEkuNl5R9SGL/6QEyTu+x2e9P3q/Sr/YAZcUSWvaaIcCPpE4KGGCCNbDJtabd6GGBF
	 Z9pxoeVFPSO9bSFgI4DR5VL/EDPYi9kM8JteO4ymzM7J4a19IHAoZqjtf5zTf8M6/ongE
	 pOQKqAMUHUJBeQxWjrytbFRoBE1suC+kwx/umcSir6vi9MSce99L8epYBqGJRKfsRSpBF
	 KtF3njI+Qz5hMoWRJZ0T1ktTj7LGb6i1TZkoNQijzhwep4SA+FkZ3FbYtfrkV+9LlTOQS
	 RbYh9aeF7sFqJCfYkKpRYhXle6zL1ZHR02tXsCF8fikKZILK0UaS2sQAknLBCPRL/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRQ6KNVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF52E606A330;
	Tue,  1 Dec 2026 12:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRQ6KNVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728701F0092B;
	Tue,  1 Dec 2026 12:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126803;
	bh=gfTcrtZY/iJYzafmzeVkY51kGB6JInkRv3/++NVvbf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BRQ6KNVHJZJ3a49wOi/zvX0JAdKcA23dF9ppRjU1fQ2oH9sByOtwJt3m1AY5WHWWA
	 hRtAuoCCgegGHg3E8bZNImTGQU0syrrdYs4iH5m1U6zIp8I1th9tk38HvePI7rrk4b
	 QtvvMO9qSAiuSQ6dnsdJbydcFRP4MYrbjksKtZcVLqka2PSAshy09hpnS14FynhIQ6
	 gngewGs+iKLnK3ucDfefpW4Xz2szSGOrOmJaoLbRQ+0GdWRIImO6HmCEHdRf1t/yhe
	 8bARKPu42UmVmZ8ShzkCWV53hjvNpDaEC+EV0eqUlBBeIC+XuYRqVPF5JjU2unwVqv
	 14pp9KXPpy9bw==
From: Mark Brown <broonie@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Felix Gu <ustc.gu@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261121-sun6i-v1-1-ce211aace0e8@gmail.com>
References: <20261121-sun6i-v1-1-ce211aace0e8@gmail.com>
Subject: Re: [PATCH] spi: sun6i: Release TX DMA channel when RX is
 unavailable
Message-Id: <179606239176.253439.3873620937431198945.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:13:11 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QEPWKVpIBtvm78wCXjTuXMSZzo3GPbvczXcDvuOe7Ks=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dgRwr69wvM8dbeq+eeMktgDeV0nPbkx0uBbev+ftm
 a21f8SsOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRqE0M/+u3RE5j2l08Le5C
 1rRnZjUVnz/oKr42+Hhz6so1VhWWB2IYGW7xMvm0KNkcn/0y0q7w7eLg8j2XY7iV+ZPTjnn0v59
 +gA0A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 21 Nov 2026 00:05:02 +0800, Felix Gu wrote:
> spi: sun6i: Release TX DMA channel when RX is unavailable

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: sun6i: Release TX DMA channel when RX is unavailable
      https://git.kernel.org/broonie/spi/c/ae279d4e6fdc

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

