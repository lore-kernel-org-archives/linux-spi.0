Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648194;
	b=bZWqq1ghYjoad2gvRbvOLSAeTaRA0XcS7igiWnRdaPJ4kiS31r2kDna2ZCVsLxU0g1sW
	 gg3F8hKYAfhpQ+3G6RezWpQBXpoXPVU0cP5tHJZ2mdlah/k11sL2smN+b9uziXWJkKu/Z
	 HrDOLglJkTPFDO5pm1S2uNP+HKks83ogyUCKP3A8hneWnvHRPiDDOITfrO3reJ47uJcMm
	 rSZePahzSUke8/Qr2FBjEq4pNO7ePN5/gekeG49+46uubtmgRZGyc17Klg227YpmFzZCy
	 md2qWFWCCz3JbVkgnOtKYe6cA0ESA+SXjS80k83ZhF2saxLuwbJnuZq+gT8GnvOy4ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648194;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yEOGsu4hSE0R37iXz1+hI8na+txYk0N9wq7o8eNwZow=;
	b=KEJIxg9ATtdyjPTsuf5Mp6P/JHu4/6nSGefDfnOUJcUZkF4e1po4xg5OOXDfZNZ2n3od
	 8wSlfOeokfNZhvEGuutq2bWYQGBhE0LzrTyB5H+wTf+eiXAzDV+4W5xEm/KEcFxtbPP2J
	 pflQySw78PGNuZvLTwPSjHc0iwc05UuJsnkH1GdQOgKBPwGIOZJN/g/z/LToNcS3ytX7/
	 NVolHkIHfVs9KQ9H82pj5hY12EaZHw/NGG5qwRiGLxvql7eTeUe2un7NThnOw/wlgKfsk
	 ZdzYkQHbNEl1iVlfjpxQIChJjd6Wcy0LMdJYzucuddfU50LEAP7ncgJdb4Qt/+TM6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQuwFNxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9871606A321;
	Mon,  7 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQuwFNxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FD51F00936;
	Mon,  7 Dec 2026 12:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648194;
	bh=yEOGsu4hSE0R37iXz1+hI8na+txYk0N9wq7o8eNwZow=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gQuwFNxzj4v1vX3HXw/MbHLAVs77cAW2C55ltu6m/TXGqeHJ0XtT3C558pGls47hQ
	 mOh/L0GSo2Ol9pZWlnlnb4lzKrt//PDS2Skc0uDCbzR2pa6Ou7n295l3unax1tT8Qe
	 LYTvV3wJHaCU7WnetyEPHxknvdbl1+KgCialh49RG1S4RMEe0H4fkdvtc4VrZDXxz/
	 7Tw+/fQazqgHWBl5x3Ey1519OWg4q7avZYkPj0nOBEG+klSMR6LatljZWIdUYs3pWe
	 3HWdcEWn9wtmag/lVB2jiipe+jY2ETYYLMRC61OlUJwZ+2WKVS7Qjd+nyrVR0Tzclc
	 HLNfqHTuEZKxQ==
From: Mark Brown <broonie@kernel.org>
To: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Cc: Frank Li <Frank.Li@nxp.com>, linux-spi@vger.kernel.org, 
 imx@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
In-Reply-To: <20261128042018.344919-1-chunyuzhiqiang@yinhe.ht>
References: <20261128042018.344919-1-chunyuzhiqiang@yinhe.ht>
Subject: Re: [RFC PATCH v5] spi: fsl-lpspi: add atomic transfer support
Message-Id: <179641068450.164407.16800548290432956416.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:58:04 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hb+4qqAs+cB4Y97/6s1GG3+QqPs89f59J1Ml5chSRjM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1vzPF5yme2GZZZ1XjLZq+XmVK+u+TX7Y9en03IPh7
 x7Vfuje11HCwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJ3HnA8D1EY9kZtqe+c6vP
 3viQFLfA/m5CeLVN9VL9TpfHVwXZZzP8z1wafiVV/vrqGt5+hxa3dStXTD6zJfbt2qOyPUKvpTt
 2swAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 12:20:18 +0800, ChunYuZhiQiang wrote:
> spi: fsl-lpspi: add atomic transfer support

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: fsl-lpspi: add atomic transfer support
      https://git.kernel.org/broonie/spi/c/48062992aa09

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

