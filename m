Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067763;
	b=Nnt5bAhU7D2BEkiaFlKPGAFoWb/tXJIyesPO9wbbZxsJsSaz+iaf7S5SQ6Q0YQY+a4Su
	 L9sJYtnn/LTRL80SeU0cy/nk5raG0iaUXWSxqKdivE5QJALv6SzYe5FeE02b2B3Tq/bYd
	 WiP/sDkkxDMdhMUSFRMzB1/5WE3w82FTg6S1avHPQnCW5AtaBmvlxKO9gJzLWTPJtLqPb
	 xbfNZ/XH/BxGoTKIDf7REZ8zOC+l+I2CtkQvQfdhzbraSpmCWm5fnuoSsgbm6Mo2FlTF8
	 JsXKJqIJiJw1aBWYgAAa3+2IX+F4qJlIfi4CM6rr9KDHZYMKWpJ86SSUavxuU9Y/0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067763;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=UYdK9CIFtGMefZoBxkSK9ukPt6B/2vsHButXtJg+mV8=;
	b=osXDWgNO/Y6RY/0rJLUuqIays14w2JOYD5tos7IEdv9AyN3fzUhtFEBjqJUv6fy5THDX
	 6DFWiOQB2KPU0GYKFoY8YerzL5jiIIIzW5KOXPLgXtuFtD9X0TcJwgbWxBlsutsLvwcRd
	 Wm0W7tY+HVi4mTcttIfhke/OJtC8FmEMl3QRogbWV5qO+5ZqFESujB2rs+Ins1QzJqA/x
	 Z7+kHCxFo6Zu+Kx3Tpk9G65kzYWDGGJJc7F/tB6xplamM944U5+k15V+/2rhd93mXwUpb
	 hL5iFEFrrR0jSqVXEdkGmqYLdKcSEtkeKBq/rkJ2KExVPt/es1mHlhu16GAIR33/Oag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJQsNOvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63EA606A31A;
	Wed, 23 Dec 2026 23:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJQsNOvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4F41F000D9;
	Wed, 23 Dec 2026 23:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067762;
	bh=UYdK9CIFtGMefZoBxkSK9ukPt6B/2vsHButXtJg+mV8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jJQsNOvBArvfM44O4uQo5R/bQr3ptWBg2E/iUcbiQbulDHfTaZyT3MEuz4pbSVYFB
	 +0oJGz1ikgtf4reRtePUyvO75GzUcv/FPKb1Z3WfLPo7bfHn6NLFt8tZ2cFaHNR0IF
	 CZSBwNWlafx2+47Fc9+ZM8uNEsuMTxI+zsitx3e195+Lg4bzVUZXd+TQKVKci0qxgE
	 mOtYsMaz3U4bDtU//+h5WGTnPBAYDCygB0qa2qqPytmH7UnHa4Cll/PnExwYOU8GT5
	 tPOKo7nQmgkarNdOMSALCO0rUmXEcDlEBWHFd53EErUvD+d6xovYeZ/zFle9MhOgFk
	 saLXqWm3GLYwA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id CB1303C1C744;
	Wed, 23 Dec 2026 23:16:00 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261220095647.660606-1-christophm30@gmail.com>
References: <20261220095647.660606-1-christophm30@gmail.com>
Subject: Re: [PATCH v3] spi: pxa2xx: Load idma64 before the controller
 drivers
Message-Id: <179806101592.962067.17041582007614047585.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:23:35 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4YrYt5HsuqxRc1yg/zE9A7JUaHc4D/n+/+tgal8Jbjs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1wgzSD3yxXraV52iewnLrUz9mCRQ9XBZmYLrxtLrJp
 qRLAS3FHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIdT8jw5LENkbVffqcqV+b
 BW6tS9dmzzP122g0LcC0v7dj1kvpEkaGKSsfXV3u/tRzruZ0Kecur3VT5I8w+v3369Dbbcb1Qam
 QBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 20 Dec 2026 10:56:47 +0100, Christoph Müllner wrote:
> spi: pxa2xx: Load idma64 before the controller drivers

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: pxa2xx: Load idma64 before the controller drivers
      https://git.kernel.org/broonie/spi/c/8319d07fc5fa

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

