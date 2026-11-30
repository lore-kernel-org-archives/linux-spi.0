Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129950;
	b=cr7ay0uK5zHG7WYmU844kPJ3J4GrJ5f1xUEed5qYuZcWkYEmiloP3/UAfCqunA/wf42z
	 fw/j1c/E4Hu68A+3wj2SPT0M3uADRvcALUZC5GvUIssaF1GNEqSaC91QTn2SE2mQUEnR0
	 s8yyW4coHqBg09560j2A+epP8pdIMQvtdbvB9/j7ekRO17SUo7ytQVpe0EiWzKz8e7+or
	 PhYkcUGaLOucrMs5J1yjrjiGpeTMtWFcGpETOlpR3XY/7sMeHMq7wW8317/orNX+oJU7T
	 g8GjJ7joEEPJbbGq9MiNkmMNVVO/8Q0LKnMGQ/8SHLcOB6caFkosO88296W49dKblow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129950;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6fZ5TJAdIhkxSWwJllfT2HdyC9KqcRt9fh71XGXKS88=;
	b=eGIIlhvQjEh4T81HiuzU4OhP0ySOpEcAv+vv8uLLpqG2u37R7FCya6rXpBohKsJXqUxR
	 jjBU1yYs9ZWBd7fO11eq2e1esWXh1r3FnReKjDPk1npiPKVNzo34dEO8GdHt4EVHTu8fZ
	 /ckNEOh4OkvKJMbDyEN352ZNbr5lEmqB32D5mZgigkXaBL/4fGqiNGh8BRSl2sv2XAnE8
	 cZjHaZYJnfx/1fCfidFskqa7NkdYVCVhlSC3HqXYPxuzDzFfnQF28Aohgl3kQsh5HFDse
	 Te2DzhB2wbsvR4pl75K8Q8LGIoioW4bg8ay9QILkXyCLXhhdojVX+B1XmFLd+iqyMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCMnCVaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C06F606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCMnCVaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2F11F000C1;
	Tue,  1 Dec 2026 12:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129949;
	bh=6fZ5TJAdIhkxSWwJllfT2HdyC9KqcRt9fh71XGXKS88=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HCMnCVaD1S1RcuBmqZmpVvF6eeyvKs6z84vrxmjlDvNgXcjhXXHSyUIPk8ZCc840O
	 FOLAuuM8F42ZQCWLJUKwPna6feWKvUm3YGFoaVQ8GZ9GbUwVyiGceJqAEOUaGqcpv5
	 w2hpee6AR/dDTCj2H98V/BShfv3osn7rGFKP/2serRUAcVmxS0t3N/AdHDh75k39s4
	 xsJHX6h/+OdxL8+PulTKYL78yIWs0WxDwDci8kUcm10UfobthEbib8H1ub5J8/dbhh
	 qMQOdyFt45NjYKVPSoPuKW6oqTrbP7vJbTq+VRNXG6OnQ59LE6kzD4GhT2W8OnlU0D
	 n9B/6jY7VMNBg==
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com>
References: <179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com>
Subject: Re: [PATCH] spi: cadence-quadspi: Fail probe on reference reset
 deassertion error
Message-Id: <179606707210.253439.5153243235502410181.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:31:12 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150; i=broonie@kernel.org;
 h=from:subject:message-id; bh=mPppWaz8WNXbfAChSXBlxDm5eWv4Q5E3RBCqUwP9QJg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5jsx+OU89lOnKseZnnJLfixzTQkw/vpx+eUVD6+2Vz
 mkatgsNOkpYGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRBhOGH285JnMJvEupmfBa
 Y47d2+uMh7u/S7AY3ODWt/OS9Pi+jZFhWd4yBc4o0YsbDTYoTiv6YZOT/n3C/gLjqRzhZ0z8k9d
 xAAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> spi: cadence-quadspi: Fail probe on reference reset deassertion error

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: cadence-quadspi: Fail probe on reference reset deassertion error
      https://git.kernel.org/broonie/spi/c/54e7c4d96475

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

