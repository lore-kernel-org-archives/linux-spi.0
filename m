Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155431;
	b=ACTDToGqlRk+a+8RjAfK8cmk0kWR4TwiXGA1KhPO4AeXOtEuezGr8sxM/074ByOg+yEZ
	 L+1MnXSKwVA07C8O/D99ven83dOYwtYp0Jfe736ZJEXn4Pf1h6MdTYJ1JbcLg17VgVwE1
	 5cSo/KKxSe/aUCqudRW5CSrZ0U/4gJi+/OnHTdxEgyO41irDFz6b4SJYAw2ysZWmYstF7
	 jFjgt39/s69VG2oMh73A+XeDcByMm53ZKP5cQh2y7+ulxYngMS44SdpP9s8nt4sesZoSL
	 gMlQlsNq5ca4BuuYU5ivOMLsuehQASAru4OwNIoZ+IHLEbw3t45gSiU1q+MmODunFgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155431;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=dnhRHoXIskymNzny2PyyiVLHNbW4Ag/Z5mB1+2hAdbg=;
	b=RQ1CmOedGZXtVktFmPjxQLlBuk5BeWLEHW6vqlm3PBt0KXm3OF4T91jTbnT3++bJe6zb
	 aY0TV2kkdYycY142pjUF3jVJqVt0EIR/OMH4wCfu2MDaTYH9i+seL8K+Dw7NmlqWBYurj
	 Wr8lgENbJY1rgIrXeiCFstbXu8QC10mGgTzNUhxF2ZCnPuVpuIecVN8uStCyG/4i1/0AX
	 HhUZYiduecDWR5VlIEJSErnc+nqUPlq6zicdcpDQr3rtP8ZQTal3EFZq5Xw/+hYaL0bFI
	 wnpFXsPDm4KReXb4pjx8hJRYJ/fRecjRQtZw6E8OPGJuA3a2xs8TR915rdQMTGMIbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbdhqTBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C81606A31A
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 23:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbdhqTBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66461F000D9;
	Thu, 24 Dec 2026 23:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155430;
	bh=dnhRHoXIskymNzny2PyyiVLHNbW4Ag/Z5mB1+2hAdbg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QbdhqTBAwjrWSm5bcpykX0+q5PgDKjnn+xL6a3kxCBA8LcMpGwJWXd+6LRbOxYBLT
	 RZk+NUszOSLKLtgFmpTKEwL7eDTFg2K7sE/8msWlGLuUdGURNYpcq80vsWy95tRL0S
	 8XNaJiGmdHr9DCEDTqPf85R+yuvETNiXC3qL1wHyU+l+qUwyDHJikMiRugZF+bjXuj
	 +WTz6mso+RgqoAbW3QfLtotrf7zpHOHek3nFuSSzTaB+RD5J219QF4QDHXx5fnkaVn
	 /9boT/Gwsl3Of6OgTB4S8yqvfPiPTe4esF56L1uqS2apsyceOl8WSE2FAOEN1z60VH
	 FN7RLhvzwGXrA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id AE0423E69264;
	Thu, 24 Dec 2026 23:37:08 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
References: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
Subject: Re: [PATCH] spi: pci1xxxx: Abort suspend when an SPI queue fails
 to stop
Message-Id: <179812750572.962067.8954029618260962582.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:51:45 +0000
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

On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> spi: pci1xxxx: Abort suspend when an SPI queue fails to stop

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.6

Thanks!

[1/1] spi: pci1xxxx: Abort suspend when an SPI queue fails to stop
      https://git.kernel.org/broonie/spi/c/fe34bc24e17d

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

