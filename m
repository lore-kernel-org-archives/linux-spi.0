Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347008;
	b=uloCN8mBLgVk8AacdjtDVVz3RfPWbjGiF/qDgZQqJGAho3f5JN8YPYT1IofzgN8ic3xT
	 d2Dd8MbWHOLyqTfeva9SLPLh2TNm5Qtx3yLQUi4h7vVL9u0LMJhdRhtPenMUPzQL+uhYw
	 15FMbxrMQNIH/qFdmbL0VxhH5Io9UvXgArXLmaTVoWhc1a3fEeuXP2OjO+RGRjNw+n0P1
	 i73/bhXeEHPWZylrpUK1Wlj4bHn7TfhWcMTkjzXEp+9dkU9B9XBThUIzbn1vH+J7x0zEQ
	 jaLUZHuyWRlrrDe48aXT/FaPrY/puc8IJDkpwoM3PhfbM8AwYu64g0bSsguAT6ZfgGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347008;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MsjxoES1ojnC2b91d7+qhSy6KocKZpuuoOyf+AmjZmQ=;
	b=oO4YWJ3pnsQqSD/kngDwvgpEeShg4zaRBU2CZspw7P6Ln7sLcK5jzz48TJxyw8EtvR7K
	 c82MHtz627ngG2oyHEl5iz/tuiMcr4lLEGrhiw+4riXW6c9t0t9eMQ5Od+MpwjKpmAO1d
	 rUoA8yMQfN9ChEGKcANNIcs2sacbZMOw+t9IPzP9jlR4LMFghiCLJRTQ/S9vXCULauOPW
	 JTjkzK0PkcIDu9muaqXuqwjaCtg50jL/USAqRv2ncWZ5pyuP7dV23ivkuvf+6Qx12vt0k
	 dHlPH+QzHEkt7KeuLB6/vwNlz4wP1uhW7PB850p/HJT0xRH30jXHWFgqOg9p9MK+CqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndQCOjDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94CC606A322
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 15:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndQCOjDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1DF1F01565;
	Tue, 15 Dec 2026 15:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347008;
	bh=MsjxoES1ojnC2b91d7+qhSy6KocKZpuuoOyf+AmjZmQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ndQCOjDQ6+pDuf7Paa3Prhy9RWhOCXwjVCVbfuOFZMP5lLYR5hNVUY2DClzvPhC/i
	 qHpVebJzASzZqqQGLCH/ODYNgsPJmmkUIEkyOaZyhcAZtQxv0cpXHTLgXmkqTcmdx9
	 wZgafWZJUSgFaiJU+9U69HSO3NvVkWTzDkIGrvo7Vx+NeKJu2NZs9rtbpWvtKkXZvJ
	 S31G932MrDs4ITGtbxfR4rnyXzoOcIxaIv3w7FAgEWrKAt97lJF1Y7qur7KkFFf10t
	 3RlpmS5c6MtqF4o0B2eD9Xhhl/YaxKImLtSq407I2bD7DnfpV/jvAmpAlxmpqSRCao
	 GQ54u5BvT5I7g==
From: Mark Brown <broonie@kernel.org>
To: Kian Kasad <kian@kasad.com>
Cc: linux-spi@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>
In-Reply-To: <20261213103338.381649-1-kian@kasad.com>
References: <20261213103338.381649-1-kian@kasad.com>
Subject: Re: [PATCH] spi: bcm2835aux: Support LSB-first transfer mode
Message-Id: <179733610958.5619.4900261469010399624.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:01:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1108; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JW9I47QbLupPJ9jIImJRIOUr4eQKvu1r3yqR8tfRBFI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVw/Y6fQgV3DP17vRjq92WmH1nvR6wWvBXbZ1f+JuPu
 66KV2oc7yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEEvQY/in6lr4Rt3e9FBUb
 zNxatql2j3ZqsjvfpPrC7bseOu6bvZ/hn4b9XJ3wRd4XZgslH18y08VngnnNjNaCL3Jrp+qu/m6
 zmRkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 05:33:38 -0500, Kian Kasad wrote:
> spi: bcm2835aux: Support LSB-first transfer mode

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: bcm2835aux: Support LSB-first transfer mode
      https://git.kernel.org/broonie/spi/c/c8281933d3b6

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

