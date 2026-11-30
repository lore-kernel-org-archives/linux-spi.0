Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=BlURAcoDY2ItCf93hxyYbh2TXCCiySe86PS30N2Og/SI/wT3Mg6gNl8vHuOyBR2OkWty
	 iAYvscRtGp2JbJXFqAqU3eFgDEBvGHzbs6UHRHlIzw8UrodpBhThxIAbEMs3NeHYbL1TX
	 NPZatwTvg28rcD2U8CJPaX2V13VhmesdxbMZqEX8H/JZUTNvzj7SfpzxnzEiGuvL9lRv0
	 0d/0/ueQDF9bKNqpfZknGPKhvYubxabHdDDycQVN2GDhGDV0xRIcILLhqBpO4M0PLaTf+
	 59FzqLgiX2h4EBndPNYIkzhI89lPuf/hsLoJmDB/8CTnnySrNR/lCUoYdtCurMfpbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3eSigTfIkS6uaD2+sbIvZXr39yaFnGlOa4BQO9/fI1A=;
	b=bEHvQ2eVt4omaG2Qb+JbUAdnbgU9VL6Bo3yHcCzj34tRlEPdenFys5gevqYEjhrg7p5P
	 B0o0x3aoutNB96q+Ppg7Zw/zoR2Q9EPzqDFeQp8q9QYZJOi5zArvSd4eNCZEKjgdwuJj5
	 LDsSKPZgn73aH4NqWKJrqE/ZKV85d8tSBA3zRyudaxRdpRPBjP+jS9C8bGOYHOdHbvnTw
	 ngBS7Y1D7/+f0n4x6L3QZOOV2C62+udEdY1GEdh3yYz5C4p4mhrXD2aP3YBVzm6cl3CAA
	 vIsDEqhTiqNdVmoQ4kBJXhbpmvqwgAB+DkaKYtV/IwwzeFIUPbdz3xSvkzsTFS0zRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqXiqnkk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950C8606A334
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqXiqnkk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405F11F0089F;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=3eSigTfIkS6uaD2+sbIvZXr39yaFnGlOa4BQO9/fI1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iqXiqnkkhaMgz00zjBKwr3xOSV1V5Q0pxSschgatRast9EOMvIBMbx6trjYFqXJSI
	 mIu6vedw4F58HWYEi0K+qIocI3mvvU7KqrL/7ZD+ByBIqYUUETXuNPGtTfNbxNPnpp
	 SWbbVHSCgZZT5f9AMFP03gioLlcMPsa4yUvhU88LvNcJ0K78Hj4eQb8FjAbpBCuTJL
	 j3Ws5lJZY5mrrx2nmfK8Kn7FbgKMOiXoaDf/gHH0iK5Ye0+6CA81W3YaFR3J9K08iG
	 AvZP3ihyH9QayxxvZgXnCtSvCzBh+QwzVd4edW9lBdLjZ+aDVPry+Ml3p6Gnuc8eFs
	 RK1KGfP2fpvnA==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spi: cadence-quadspi: Fail probe on reference reset
 deassertion error
Message-ID: <20261130-impressive-furry-sparrow-bf5dbc@quoll>
References: <179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On StarFive JH7110, cqspi_probe() deasserts the QSPI reference reset
> through the SYSCRG reset controller. The provider returns -ETIMEDOUT
> if hardware does not acknowledge deassertion. Ignoring the error can
> leave the driver initializing and registering a controller still in
> reset, preventing SPI NOR identification.
> 
> Report the deassert error with dev_err_probe() and use the existing
> clock cleanup path to return the original errno before IRQ registration
> or controller initialization.
> 
> Verified by source review,
> git diff --check, checkpatch, and driver object builds on RISC-V
> StarFive with reset support enabled and x86-64 with it disabled.
> Runtime and hardware reproduction were not performed.
> 
> Fixes: 47fef94afeae ("spi: cadence-quadspi: Add support for StarFive JH7110 QSPI")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/spi/spi-cadence-quadspi.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




