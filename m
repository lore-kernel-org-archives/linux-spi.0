Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478319;
	b=5mEQaaqUWvwJETGhWAZPUUozXNoB5u/KsJnuplg4LdR8HJh7tMCCnaM8Rid/KGfiRcQI
	 e5tz5GPNF2ZIoYwsV3SwH6TmdiscIbx1/HoScDCf/8UiQDia5pSS+AOXjRMgrOG2Zrl+a
	 NizdXB6pkM8OcbbWOtp1/5gSzORUYR6FnXdqTs6YLLb5nMlJGftzDZ7oawNEeS16iViRW
	 eV16LuigxP5hA1b8YwAUYFLRTrmHF+asUfnhkAlQTN8RXBhngaKfbtxgQO8fw9D/4Pk6q
	 ovwQYnoUPKpMyQ4oqe0aaUHeexSz2JMlSzH0SsFiooKtq7L6npBUjeMZu6jnf9wU5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478319;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sKdFvr2ztVb6bwoIp0vF5s+/wX671MRONBzJz2IbIrw=;
	b=XQanBe1fD4Xk8xXVEU839OM9t7bk4sr0cRlCV9HUGxic37MneIHvzRokAtj/4Xtkm1qI
	 jAIhvoPHdI9H4muJRCj+itD3z5oULrVzXF3FYDWxrZ2VaoMByyn7Ttwr2+VsificUPhCv
	 jbGqJvWEvq0qaJJ/S8bOwvxMeCqhZcx2yU521rmbnMqbh8Pxsx4psBBKU7d7UvNNJ4uNQ
	 cr1hCrEQNYuogihd2Y3gw13DIwyR5Ef4fs9Am04rkVVO5fFyFabCCnSGEp/XByHkVTEsU
	 AtQNiFg6oAoXmces8Iv0dBwddXjS77WCkSJQMdMvAh9NuZlsif2sCxA7MAT6NugUwmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GwlC/LK+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C45606A31F;
	Mon, 28 Dec 2026 17:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwlC/LK+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F60D1F000D9;
	Mon, 28 Dec 2026 17:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478319;
	bh=sKdFvr2ztVb6bwoIp0vF5s+/wX671MRONBzJz2IbIrw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GwlC/LK+MjEiniqPBPNkpeFYqj6AuLf5DWJ8mi9IVhwpspqV6UWWZ9OK8eWTjqVB7
	 11BaR26DJwL3EXENqWi0vwRELwEACuQTcBOl/war6kxpkrXBXdH58MRxeCzsK8Sr/7
	 6IO/xw/AByYUmvBEKaBqyc3C5zK/29JTLO1Pw73FiXCsacfSOYSNeqJnaRFkDvh+WT
	 DKv0UpcMyuPy+C+9crUqlINlxZEE0WpMFhpUiu5q5yyTMtNhQO9rz3K7oe4kYF12h1
	 ZuYx7pR7vsQvgN+4xTm3ma2x22HPk2OAamQNiio1mwf3/LAJ0TovfRttgLKhCCHDMQ
	 w9T3WoWmFl4Og==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C87DF432F1A2;
	Mon, 28 Dec 2026 17:18:37 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Yuichiro Goto <goto@k-tech.co.jp>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, linux-spi@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
References: <20261224051718.108597-1-goto@k-tech.co.jp>
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Message-Id: <179841470144.962067.8000284622474847760.b4-ty@b4>
Date: Sun, 27 Dec 2026 23:38:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1119; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7/JxQBd5vxmeFhF3GZs9+8QWbFOX0quQF17/41AARts=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNZr6ds6v+UsDS3E+vu1eLV4Ytz9jzxuRH1ZeUAOWLs
 uemr1xZ21HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJzPvF8E/rZ13QxlvbHrL1
 6HhlJbeprXp8//T9t2Udcx4lPjjHsDWM4X9K6v7MzYbaX19f6rY898Ze99s2D8aFrp/FL8yTnBD
 RNp8LAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 14:17:18 +0900, Yuichiro Goto wrote:
> spi: imx: Disable interrupts on PIO transfer timeout

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: imx: Disable interrupts on PIO transfer timeout
      https://git.kernel.org/broonie/spi/c/d134d81cf0fa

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

