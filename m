Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155436;
	b=YnKLNJ8WV4jSwKTDovn6T0pa5ig9wgWnnLgGDHNPhXl65roHcBbLB5K1jTcleHJrZNoA
	 glDan+ONRtDFqT0UlONL1Es05JkzqmtxD6CPNIenk1rEBmkNVc8/nE2MLAuRUlIoxKt3f
	 Rc4uwkW1i1kUnIvZ6sR8NnObN0UiUktf0QbPtUJzBwgs1+ixTjqg+1ekciY745MpMRBsM
	 7C1GfSXz4sKNO85ICfstiddrR8h3BcAHHJrr2AfhFp3C0sZOUVMWXgQc37pH0bp9fHTbz
	 8wxM6jlgKAKxs7PUEFD3ebKv33i+C7FxtS/+U7+tJhpFG+Ot0pi2e8pFhv0s/KSLkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155436;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=l2ukVDfqdAHfZnQ677wX5P6UsJYjXXn5Y7/7m4fU8rM=;
	b=K6VEWFqVQzX62XmpWmNoaOBIGSbnVVNerVBO6HOcEIbzmSNSkkWqz6uu8fHvhbWqWw+a
	 qNb7COFjAK7bwOv/pboPNDOccac9QbvQJLs4FjZSWkkGEYs1PZSBKn2bfDl3NkQxTOOr7
	 uEjXOphyeU+ZqkVTLzoNfPAxz/QtO7xGv9yH9Oxro2V0qwQUVWhnk/jQDEybG2EaXYDbw
	 OC+4VkRKZBI2gKwN1t78V+4BRb5yqjCrfxmeR8vRFCswQ1yRKASYzplO/gRTmFBlG2Dvk
	 jq+9STfeBKzKQbPjw9LXNdHbobRfcCYWRqiC8X1PsU0pZ+YAPOKxXv43WSHYUIhCr4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdX0bV0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FDD606A326
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdX0bV0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3F01F000DD;
	Thu, 24 Dec 2026 23:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155436;
	bh=l2ukVDfqdAHfZnQ677wX5P6UsJYjXXn5Y7/7m4fU8rM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XdX0bV0FQV9LzVXC/JBlb7np2y5PMiJ2/axHaJqYOc9jRaANUy0e4DSiLavDazsaF
	 VTFaYm6uRMKQ0elNOMDvoRs7KSz7sO3/YAyC13eXxpmn6cKYipTBWVKyGFghnAifMQ
	 xkHVuOTIhev2bxbJPJPUxwkfAc9whxqbGlv4nY6mgKfVgOunKKx+THBGPx7zukmtX+
	 E6RNPy6/K1j2gR0zbdwlyMEsFLFTGcuURlzfxIJqwkgDCkzHtk1f+vO6oMmcgwKNHF
	 rAA3C9MrnBblnFvIWDy2yHjtSU2Vl8zQlVg3g1gANY7Oskdm7j78Vz6vmZLy1iSojF
	 DvE0LUYNl1pLQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 1DA443E6928F;
	Thu, 24 Dec 2026 23:37:14 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Wendi Mao <maowendi230@gmail.com>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <20261223083256.1807-1-maowendi230@gmail.com>
References: <20261223083256.1807-1-maowendi230@gmail.com>
Subject: Re: [PATCH 0/2] spi: oc-tiny: Fix mode/CS ordering and drop shared
 setup state
Message-Id: <179811697784.962067.13708701136064136617.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:56:17 +0000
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

On Wed, 23 Dec 2026 16:32:53 +0800, Wendi Mao wrote:
> spi: oc-tiny: Fix mode/CS ordering and drop shared setup state
> 
> This two-patch series fixes mode programming order and removes
> controller-wide mutable setup state in the OpenCores tiny SPI driver
> (drivers/spi/spi-oc-tiny.c):
> 
> 1. Move programming of TINY_SPI_CONTROL into a new ->prepare_message()
>    callback so CPOL/CPHA is configured before the SPI core asserts the
>    GPIO chip select, preventing a spurious clock edge on CPOL=1
>    devices (similar to commit 3abac122d4a1 ("spi: gpio: Move SCK to
>    its idle level before chip select")), and drop the shared hw->mode
>    field that caused devices on a shared bus to overwrite each other.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] spi: oc-tiny: Set SPI mode in prepare_message before asserting CS
      https://git.kernel.org/broonie/spi/c/1006e1102771
[2/2] spi: oc-tiny: Compute baud divider per transfer instead of caching in setup
      https://git.kernel.org/broonie/spi/c/283edfe11acc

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

