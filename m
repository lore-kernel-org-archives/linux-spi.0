Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=e5jRuyfDgxG2Z+/JqLORBUzL2gLi0Rlj82XazJSaajVIOYvYm1YI01ZD0FIWjLT9iGHA
	 UmJaYj2I6y9qHGeH0k1ZOqvwff/rK0ksuZOCIxajtOJDOXVJ8kdkR/gSfjpNC1hPLUmZO
	 UbSV6CcYi9+BF/0Y+Kr59T01hjKrsESxQLPjcFEeT98b+7NtDQ5IsC+vgNGqlvDO2cHuh
	 j0w6QPSw/jHcnvdtdLodqhj95x9/cHYhZS3OzP1xKwOnJKCMwCfEOZ4F1HasLrPMjAdmI
	 zjDhqeuCasQsisp7UFcm/yVK8wTRgOFTFv/RVEVGbKDildxiPZu04dmyFWqVhT5g+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SSoEgTa9kNy8NqbLczEC98wTiH+9qncBxGiHDCbQUvE=;
	b=LfDGS9p1NwA5XZhz1Xg2iN3OkIecjZRhVlnJ70NQbqLjfrMttg6VMpN2Ez8DDze1xVyC
	 yQYJeRk2uGHxlC5vHzLh+MoD3ULYRlOV4sxw1y3sWZtvSK47yJ3rWOel23fY052+rXYJw
	 Q9NgMwTHPLWnFMOMULacQZAbjdHSzm1GI+Soh8Nqd6xKPhNUXon/omwkuGzSBVRaKKD0B
	 qOwOQ0E62h6RNh/2ZHEr1PI0qonONLk42iuscBgio0ljgDOGzRUb0doURqMMK0UlPJhpV
	 rTY6SSmJGzTV8MQzTgIy4LrMbhauRosWhgEG9+1ECFKKYQup/fheCuz3g2p73jKLTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNFGPeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB3060A2616;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNFGPeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4E71F0157A;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=SSoEgTa9kNy8NqbLczEC98wTiH+9qncBxGiHDCbQUvE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lxNFGPeHAmbrFMpEG49kVTMbOUxegHuzriaxEGqmW0OkC6AjwWwKE9ZaCUKEpezQg
	 RcLaM8oGYGMR3ajduuzsaOTVzFGIs9b2oeW57FohxSWntGNT3ZfgyJ6E3J2edYDv+C
	 vBQ/tJH2zL7PP36z5HewEN+c4FdlNeCcd3c6rmyFKoM0/4tjgo4A7QYp1zEKkEz20m
	 IM/o29qQ+cPXdSmGBoxGk1EUPW9Pad7rt+XA3EkElQFhVG2oqSE8SGXzOsrrasTPwF
	 XLnCsR81tCrjoezoEh2qr5cxyBM4RH6niefwu85XOXt/3A3tLmW55u15vMVpC/UrAe
	 Xsmj3qiXBOM+A==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spi: mpc52xx-psc: configure PSC before requesting the IRQ
Message-ID: <20261214-nostalgic-outgoing-tarsier-c0ffc4@quoll>
References: <20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:28:53 +0800, Yuanfu Xie wrote:
> mpc52xx_psc_spi_of_probe() installs mpc52xx_psc_spi_isr() with
> devm_request_irq() before mpc52xx_psc_spi_port_config() masks the PSC
> interrupt and before init_completion() initializes mps->done, so a
> pending RXRDY interrupt left by the bootloader or a kexec boot reaches
> the handler with a zeroed completion.  complete() then walks a zeroed
> wait list and dereferences a bogus pointer in hard IRQ context.
> 
> Move init_completion() and the PSC configuration ahead of the IRQ
> request.
> 
> Fixes: 00b8fd236764 ("MPC52xx PSC SPI master driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested with the powerpc cross toolchain (gcc 11.4,
> mpc5200_defconfig) in default and W=1 configurations; the patched
> object builds without warnings, and the patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Runtime testing on MPC5200 hardware was not
> possible.  checkpatch --strict is clean.
> 
>  drivers/spi/spi-mpc52xx-psc.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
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

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




