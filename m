Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938884;
	b=yegRXMrr+8f9ul3ySoATHN69x3YiqOnetEWmfTZWIj/UIg/2/qHOPDcO01BugAqZJXBE
	 uxTLUHhLK6amQZCuwPGrYadP//v59whIfviSRx+Qpj7ayEP9baHCJ5ZrDKf8sCJ2jKueT
	 c/CjBqU82Alu1Cl8IRn/PYAARS8C23zO6LCiFxfaCSBwJfqEH3ehF2WpH4ZfGeOR9gfby
	 CWHVwTrFKnEzr2ktrXDFVlol2VKlG1IHK9PHRifCl/lS3ZRJMY4A6hPIMo6UHPE9Sbg6p
	 Cr/4aOt1zAMW1jDSVfxpxZZazycU22pQw++c6DQgRuLXVmlYJLvCtfL9427lc/Ypksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938884;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H8CCRkprUzdCnZ7m/DPfGS/S0DUamtLz8FAGEI3ZzCA=;
	b=tSjdKVZuGugwNsMzZUbb7VgdYJQzCcGOrP0FDJfXJegh6583JkkOjdP20GlqUOmhDTuW
	 WAhGkNQl3W84jRbdu/w6OXOZcmPeL4ny/hDWfcNuv6rVET+7ksHqC42oJd4eEA7aIPdl5
	 Zbm2wGld6k5DRW34X5N1u/xNOLauB0VldzO7JH3koa2OOBFhLdexv6T3D7Q3qf3KOO2+c
	 JNB1EAGdniFji3xlFU88lPTFDNZWufz1eJS2/A3HbobSfX9ZqZAgLLAC/jma8DSMZOiNr
	 4dZVgKsMbtrjyEmq8/HfD0UDnIHbaHYOuM/kg8t5TmJYWQi/Kyj5goplYcLaHBLQj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe5WlKWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B42C606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 21:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe5WlKWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED2F1F0092B;
	Thu, 10 Dec 2026 21:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938883;
	bh=H8CCRkprUzdCnZ7m/DPfGS/S0DUamtLz8FAGEI3ZzCA=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=Oe5WlKWctuHnAKoPnc1PrUBAuNN1lNzonp1GToxg1UUsi9WG4LtpUjYuVPWq1BoJ6
	 0+2h+umCqzv8pCFodaStIMMMkHiKLRZRthZ8j7UBesVZeAKyAsKaVvkNOALnPFZfxn
	 pAeicm8vRSY7nDSBprQ1kCTck59uvrprxGOaoHG07ObGD4RGa9OfEyJafkuW3wolRB
	 N9HgaDDMaatSoZYi+Cd7J5xdgk2v780ZQEgG0iwlxPsWbqHEsGvPVSIcZ5Un5HdOZc
	 Bxh8Fn18E2qMoBnzvSdifE6BZZ10K1W/8c0l5eSr0bwwxByGi6i9kV3Qci7Nxal+06
	 cAwASX57969Aw==
From: Mark Brown <broonie@kernel.org>
To: linux-spi@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261210071402.21414-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210071402.21414-2-krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2] spi: MAINTAINERS: Drop redundant spi list from
 drivers
Message-Id: <179692962045.176092.16826048476752955668.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:07:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+O39x5PV5HAeeLKA1aNpNRAew4xAwnGAAFxO1Ow1x8Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlZRq/zKtYLin+7g/38Tc8OeXV3V9j506TrJqTuE35L
 dvWr4yrOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAnCRdQz/NCwmP5x7vIv3rKpm
 Du/GwpkrQxsZlyypFGWeV/Lt/jNXM0aGxzwzlnuxT65r38N5nD+DQWmpO89XMYc1Idnrdv4KOyz
 ACgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 08:14:02 +0100, Krzysztof Kozlowski wrote:
> spi: MAINTAINERS: Drop redundant spi list from drivers

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: MAINTAINERS: Drop redundant spi list from drivers
      https://git.kernel.org/broonie/spi/c/e73827450243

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

