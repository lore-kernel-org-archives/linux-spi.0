Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124236;
	b=aBiGF26NTpO+TKiKi2lrtSjYpAFq5zz6NNpQMsUdxD6UCx2oukw5Js8zqUGsRv//ZUA0
	 kCIo5PKr12U6p4f4EBqiFzDRYlDmJM4YIJZXgdhCgWHHNjUpeQJdWyD16D9/48B1CeBQd
	 GW9w+WlJavIZ66KAOQ3pUTBQZ9FEJmDiuW5krXWPk6k+2m3v/q7XniUfxY5Cjtpe8Gnh5
	 G05uIrOVA6W04AcBiblBSFEobIjc75jB2sm12pRq11ac05pTwlVhYp4c8u+kWPcDFiBIq
	 3CqN4yj2H72Mgjty/VzEISl2NTM81CnQ2jGSSzveGZ+9PnNAF7m/UEQWVq+STWQ1kGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124236;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xDnGdIO+L2nWRo6W6TZz3zw+dKfB6F/mdMV9HOTfC6w=;
	b=5e7pPxUzHOsT0sQtLOEL9SjKd0opWyWii6f7w+WzIjW3DQbDb4fDLO3Q4hS6NG0lvxZ5
	 7r9Ts2O5BcSCBbToCIx2RgM1u2PXgaC2D3e4NW8l9KdiKwvNeG2aB7Ai1pLHL4AvSFkRt
	 j58QhSq1A3l8qRziNH4oHcWUOo0myy4nLYSgVftUbvX2W2P7EO9pwMADt7g9HehZpb+hA
	 YUKrBkKtUd+JcmAn5F+JBYfEJ6zuXw3BRFsYgqkbweM82+gF7x7r9mb3FcmFbmUqka5/H
	 P0N9HiJhmw73y8/JM28vbmFZ0FgU4D47HNnu7xT17UXSDxJoo/bClv80usmzfuYasEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHwI9J5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C16606A31A;
	Tue,  1 Dec 2026 11:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHwI9J5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82F21F00893;
	Tue,  1 Dec 2026 11:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124236;
	bh=xDnGdIO+L2nWRo6W6TZz3zw+dKfB6F/mdMV9HOTfC6w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CHwI9J5J2qu1+ZPL9RAQYkg0rk4twWZ/ZNVB7B/iTBmZ/1RHuzG18OuSSijclr2R+
	 sGVJbooq9o0k0PBUxVVr2N2KQMu9wLfENIjDp88vUs6YJfQmguG3BsAjhGaU+UJ9jW
	 1pdzuwbCPayg7NlfjtGQNuJieOHGf3WJw6O311IdNFmSjuOFJAdeT3VXZDcgvdm02l
	 dLMySs911t3fOLqlQIE6Qdb0lBG5x2/J2NbLz3FQiP24wIXsqnqqwrebBZhPX8lPkp
	 mM8q1zrS+y76inMsZD9r36Da1KXPx0h2Yrrq3QAplS2ckuAu3kJwGG0NB0Hc7vpKc8
	 azHLiFmLc7+AQ==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: alain.volmat@foss.st.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, linux-spi@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130124050.73934-1-hppiscas@163.com>
References: <20261130124050.73934-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-Id: <179605700540.253439.596064498853598505.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:43:25 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086; i=broonie@kernel.org;
 h=from:subject:message-id; bh=nE7fTCm7cg21x8KlHZA7eKvc/lxvIacJRjQv9EJrGc8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51nmul/+WnRk5zT88VCS1zd93I8uNLN9zW66HbdZdW
 Gs4yVKzo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM57cHwP5H32tt44e23Xn43
 ri3MZ5vA/cR6IkvDdxeXjZ/9ViVdU2b4Kyy88V7NkYLg969eVDAtlZmbzrPWs3nLs4h3dW3mT0J
 uMQMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 20:40:50 +0800, Pengpeng Hou wrote:
> spi: stm32: select GENERIC_ALLOCATOR

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32: select GENERIC_ALLOCATOR
      https://git.kernel.org/broonie/spi/c/123d35f02ecf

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

