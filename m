Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290981;
	b=vPVBLsLRs2+aYiPr2IlE13+eGSloIlJNy8k0gdXwSU4d19lWIyl59xDAXr+xsgrGBKkE
	 tVl7CDUAjCcF0QQzSw2wqPc0u1RNw4s0aFi///Nfqm61o9BrOvjoCG3gvew8t/Rqp/TcC
	 G0ze9+IafH2Cd8wVNyM1hejBqiREpeqQHtZKGDFOvrEte5aGmjSMtU+awbVKI2lTvnQL2
	 TDJbzTYGdRHWa+tnqPj3kJnAed5As3TLMnwx3eOoZG9K0bhGbWi1JyVb5VntpKb10IZws
	 BswyA4Yvl8JGrCdW9Zm+HL8O4jCaHBRrvqFB9hajcGRt57bdVfEYacyZTONi80o4v7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290981;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iqSRG7jCnj4v1RMJCpd2x8OZiffALjd1vwm7aGkldP0=;
	b=jR0qVzgZT1KAip5Z6e5FHfBxwvzGgI/3O1Bxg7Xa1ks3TcJJToHHsL2NAbPh8fib5eHO
	 Q6V788Bjcq89TgWJ2zSwyF5fccZ/m6SpuM4RlJ5ZKMRYR+a9ZXjN/4CBpPtbIiaKbnJrp
	 WZw3EWUMLwNOnGRpSS3S1y42xbIwQjSbcbC3I5YC3ThMeiuuDxm2c50Pu8wfuh4bLNkbN
	 /5Cz1UCsUm4l50xr67oO+9jv2KHAch4/oi/T1Hkk41oTlCuVd0Ql5tXMnr7zf6HrgskRS
	 2eFHvmQnn4C04jLEYTng2miyLAV39iSS2D0bF1l8l2uf3glIqSxrXfEtdiSnIppAoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSldISCg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2951D606A322;
	Thu,  3 Dec 2026 09:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSldISCg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D621F00893;
	Thu,  3 Dec 2026 09:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290980;
	bh=iqSRG7jCnj4v1RMJCpd2x8OZiffALjd1vwm7aGkldP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lSldISCgCGu6LNE3eC04etdT8d7sp8iA1JUkFMv3AIB8y1pT5HPi2PFuGoLj3Xqj1
	 nyLgRlBXT6fE7jlcY7oP9keAqAT234bH9Z5YH8PhwKm3wjWdssGeECTulOS5u7KpPJ
	 joKU4CIu2EQnSye628ZQzgrGzWZzlqJmPmP89IRZw4L5bt3PlcycxcF+hdfRpfgV5j
	 TrKHbSrxlxbTvzWn904xSFFDQh1+sFBbi51BRIO1xOy1y2LMKp9zynlE99XefO3LBH
	 d42pUzzis1xAvAQPKhE27KwEPitq1ULnGwlRDV9RcgVBGaOktx9nShCMlWqNn+sxKj
	 oJWgefN0YqSDA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 80D3835717C0;
	Thu, 03 Dec 2026 09:42:58 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nathan Chancellor <nathan@kernel.org>, llvm@lists.linux.dev
In-Reply-To: <20261201180855.740952-7-sashal@kernel.org>
References: <20261201180855.740952-7-sashal@kernel.org>
Subject: Re: [PATCH] spi: spidev_fdx: Remove the unused verbose counter
Message-Id: <179623423387.888730.2108705987469425575.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:57:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1113; i=broonie@kernel.org;
 h=from:subject:message-id; bh=0BshUhs+iMBAPSZMt/nMpJ0yCMUx4vT3Ay+errhDMbo=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsROaLIeaFDHY7p0rQQz6YqAYZqJ6U8Ho896ZqNno+JkC9yW
 Yh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsROaIACgkQL+9zsLPQOIlCcgD/b44l
 RISBrrXvjKJ4ew6REjSVDsXVIEcb/ddabXzscqUBANihxdGMD4lK/oqMa8R2s8hOqy126LTuUs8
 6NOz51s8L
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 13:08:55 -0500, Sasha Levin wrote:
> spi: spidev_fdx: Remove the unused verbose counter

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: spidev_fdx: Remove the unused verbose counter
      https://git.kernel.org/broonie/spi/c/aee810fc88a9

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

