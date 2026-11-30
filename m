Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004713;
	b=zbAGydWQAshoBlKAzjC/mmC9NPEI8gciTcCR3hWlwg9x/YHbZghC1IY6FVepvKW1eER8
	 tBYcD1CV/lqJaN8CbZDrkPwtR3wrkhsoDcHz79vWgbu6ICz/pRFYWlQ8leSpMOXfvDaIP
	 UgT9FhuX+koCjHBCLdhBb3qdUuSlyBk5p54kmrm4aoi6PpD5ytumVTqaWRZtVEMZ3su9g
	 l7I3VOdNeF2lo1cXaZ8XAQskd7sEqMN/D8zeebAMG+jpgfzZBAND4NLcum07QI/J+69IV
	 Eb84al5dr3KZM4dfdTUQn2Z2oARxvg1DYFnLV4ffb49FeLYSOjr4wDFzWgCvRe4ojSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tj5SFD77zSMhnfjTCraYL3zY9h3bV1PVNva63FUdr9o=;
	b=lz6yT6+LwDdahm5pE1BxsdWIt8DGPdhaPGPNbLZgjvjLrXNF8brPLkfKLdr6oZ02LTPT
	 QF3obNeqlHSA63z1GlEy6LPmtHe+WwETmu1NSvilQQvztrIy6JB77jAkJZuEzYlQkQ1SX
	 UVFiZke8+wqy5GmOjwHal9ALdG7Vg4SyVGKR1niuety9/fXRQepb+aXk5X8j7b3IuSBVW
	 s6kZW4D3SH2d8WNns1ifULvbuvcEKspgxsng5oNfyWfJRnK81qnZsJMA406Iu51jnQy2O
	 QqOiywNOs6nvkXF44MTjH5iOCXlhwGrwvR00/lDJGGSZ98x7hNNDv8L5xtidl4Aer4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OclLHRJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F125606A685
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 02:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OclLHRJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54B511F0092B;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004713;
	bh=tj5SFD77zSMhnfjTCraYL3zY9h3bV1PVNva63FUdr9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OclLHRJarNPaMkggOqBdyMx6+ejjJlpfqLckhPhXIpQp+O1lxbC+T6r2dMNJRLSzK
	 Q1t3yAzflp60CEmo67Gun/8FmmmKybaOo+V47Y/IYI6+Po91bPdgnITXUmqoC9Q232
	 QcuT3PuUfDnW4lZ2Jk3TJOJ51Cbk0W3/1wmZRriXE2zXs0e4vRKmZQOxhwTjAoukea
	 FHSla3scEDYaDxxe34Bj5Zo7eoaM6yHQa/Yxs08awdWJ6t3NMxR7Oc00aWAD7xOLht
	 XkdQtfSXjpx12zDK3/VAqK6Wb9oDEoXXpkmVjDdJUwI2fr1sY7my8YzRzFBcZJTEBn
	 IkiacoFNme5eQ==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Subject: Re: [PATCH] spi: pci1xxxx: Abort suspend when an SPI queue fails to
 stop
Message-ID: <20261130-keen-warm-petrel-da3bfa@quoll>
References: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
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
In-Reply-To: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> The driver's per-transfer wait can finish while the SPI core still has
> queued work. If the queue fails to drain, spi_controller_suspend()
> returns -EBUSY. The driver ignores the error, applies a mask that can
> suppress SPI completion interrupts, and reports success to PCI PM.
> 
> Stop all queues before saving configuration or applying suspend masks.
> If any stop fails, resume the attempted hosts in reverse order and
> return the original error to PCI PM. Include the failed host because
> the SPI core marks it suspended even when its queue remains running.
> The resume helper clears that flag before attempting to start the queue.
> 
> Reviewed the success and rollback
> paths, passed git diff --check and checkpatch.pl, and built the x86-64
> driver object with CONFIG_PM_SLEEP enabled and disabled. No runtime or
> hardware reproduction was performed.
> 
> Fixes: 7ba63521a1e9 ("spi: microchip: pci1xxxx: Add suspend and resume support for PCI1XXXX SPI driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/spi/spi-pci1xxxx.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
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




