Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989717;
	b=U/R9yL3GM9WATA8mSabag3CQmx100vfYKqB2rKeSPgWzkORvAavZQfOD9l7xdPM0Pu7P
	 4ltLGBotckJ6gUXYYE9ekQ83NssFsq3/imbSg2fktP1UYLyMT6Jew8NWhxkgBdde/ykFx
	 NQVYD1MX3kpvAp5rhZYlVpzv9THdd24aJxNTrFbLie8VCHrEd6N/cbDUV6+ztt1q4I8t9
	 oQPVfHY4jPpA9QGoarNKIyjBSWEIw4mpTUUqAVq66Y2eFV3JK96hA+mS06+7p5fK366L9
	 yaPHZ2YhQwJ98PWgH12sQYYOt1bgCztAn6dCiXA/al3dmlsmsuS87LMiboa1zBAqUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989717;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1fKhePWMgKeFml99Oz/1uq5hHnOwdXn6LRWynWMCE6U=;
	b=RTevsbeq7diXwF4XH6sJOYUel/5uxkXiilbzKONX/Ca5p6AlwnhlJjrJ1Ya88KxHNfW4
	 TPTvjTKsEe0UkzqGNKk8kHJAF831qdYGs6RpvNO6Yh8tnIMfipfhubUQb9oHwTsBcVvck
	 bq1TQwoB3+1flBxJHzpSy6xsBlGe/gjjifqTDCQQfrjAM1qyX2kU9mL7r+U8sgKt87vAJ
	 cfHED4swX0vrH/d05Cq090wxHmauIeegaY0IWWWxbRPsQfymSVWGow6eiX54ZiUV94tAq
	 p2D+XdUMpmFJfEAMVarcNsNV3fKhzZsKFHpLmJbu/kpxXtbcrmIwQsv80ZE728U/Bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abrHVTSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E3D606A337;
	Wed, 23 Dec 2026 01:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abrHVTSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4332E1F000D9;
	Wed, 23 Dec 2026 01:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989717;
	bh=1fKhePWMgKeFml99Oz/1uq5hHnOwdXn6LRWynWMCE6U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=abrHVTSVsM7tf2CpucugwWbOQAzblo4vKerZLxdKSlnQ8Q+e6gVQ2YSsTt1A5cFYh
	 4jJVjRd0nFmBlsP3UaqUi4HSCMCRRweRhVJsSXz9iBUkOmkXHaUkF/z/yMn2e+ZdbU
	 vEZ/Oo5QURBRQC77kZ9io4wFaMVeLCx7Iu9hAtupz9N4NRCapj4kef76m0o4QI60qm
	 5kvK7XfthVinT2QFOmgrtTWvRGu6m9w90vOZbDYJFq8UtqDCHNX5DdmyREOGDu29yf
	 eM7U/JsNeR7Za7o59FzrmKS+lExYxeQwgCQDtwf3G305JaHtbzhpk+VQXxBWFXR7Zy
	 UIdqsbbpXUVXw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 7F7443AE17BD;
	Wed, 23 Dec 2026 01:35:15 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
Subject: Re: [PATCH v3 0/3] spi: ma35d1-qspi: Fix continuous reads
Message-Id: <179795039214.962067.11645347362868600808.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:39:52 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1589; i=broonie@kernel.org;
 h=from:subject:message-id; bh=G++LpAdcK3n6t2oPgIwKRBiCD9nehUfvgsgPANtuj1A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1VYMnJhw9pCu9y8pn+RSff4nHDB7eaVrbVX3O8FVVs
 tV76RtmHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjInfsM/13Uo55eefDUoaYz
 LpO3vPZhH5/Yp08P97H7Z3e8eVCn94nhr1Crm4D+zLy2YxlZTN5V14TjEl9cPMNxu2h5XNvnaH4
 hHgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 17:22:52 +0100, Miquel Raynal wrote:
> spi: ma35d1-qspi: Fix continuous reads
> 
> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.
> 
> Patch 2 is a general improvement follow-up.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/3] spi: ma35d1-qspi: Drop a pure software limitation
      https://git.kernel.org/broonie/spi/c/0dd33470b2d1
[2/3] spi: ma35d1-qspi: Reschedule during long PIO transfers
      https://git.kernel.org/broonie/spi/c/4b0a3b8482e8
[3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer
      https://git.kernel.org/broonie/spi/c/ce7b5c08f279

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

