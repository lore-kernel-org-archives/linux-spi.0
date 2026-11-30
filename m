Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=2OGJoHrt8AFM9rO2Pf27Qtu9Y1wm7zDsk2wPYHw8oNujT+bTnDi1Vh9lpSvUQl36zwDG
	 jHuJle5uMv2ydSRKEwy4BaA2jplKrIFHVZNaxhnxGe6f4zm/pmZVnrNLvs7UOtjvHJrWx
	 t40YLbtx3A2Ig81zxnmC8zNkVmj77dEzP0nxwSg7s3zqvpfX4QrABfwaZHczkGQtRHo8v
	 ANH7xnbHKKYtKqmtydj4ZJjztVPwPDztUBqVEZak9RqVuB+TUQhdkSEusKTYvIzNQrFbV
	 /IsX3XE0xt80x5DtI+b6HWK+j1RTRELniML4aV47w4aR5tvTN+sQDfFL+MWT5b6iDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hPT18ym7N07AML16itR3OzdUzkcLKsK8ybtrWEha0q8=;
	b=nyLPZeblbPM+tQHqCN+7TYxVKCe0kQzOwk+5P8B+I2tFMgxPuhz/G3yvWOyOOLQOCzMa
	 Ne9Twb0W6SmjMabFwE9sNYrADcYX3+KGc+S+J7OyAkLpsraKn8uJBe/xzFpSTk56KhR+1
	 JDMnfKZFxCxDoGR6+DTErigvTF3LDxCaKbpu2Wma9ibwwwJmT450RvPhooy/eQDxInuY1
	 eQKAOzaLvd5XmGVXl9zytMYaPfgPS9jGcU2TXa76iHs4gWLIYW1sYrHPbgpo4x2TYqKbK
	 sOOnL4ea0CqB2Wek0gFYC8wD5h7nePusF1FNHiBIhSAclIugAReOig0LxS7o9dWpDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsqsdj4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DFB606A31D
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsqsdj4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C5F1F0089A;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004711;
	bh=hPT18ym7N07AML16itR3OzdUzkcLKsK8ybtrWEha0q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nsqsdj4J5DNx2xWkk9OehMeqF+V18j/IqahXAiJYCchaOejfc7fs+ORAK+PvQMhyN
	 FTNSr24V/bPGbDu3uXjGqX02/i/k4Ral4yWQ+CNxuscFrPMLzydnteLCcy1/fjzFzp
	 bakz8EWySRRqoC1cKb0i42q62KfMe84kIgZsQ4mFhvz1/xNyBKacKH24WFE2tBr0xv
	 CEaDbT7DSvKdlINL2F7nhb30KTrPirAdZ8uDsz12x6WRDEcVsgBe3ViYFyP4i69HnK
	 30HDuKy7BRvWRjk/s3B6Uifp9bIWtH6n902Tz4tBXEGasDkELfLp4Za529T6Sztbt/
	 0UCOEOK1DWl7w==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spi: rzv2m-csi: Handle reset deassertion failure in probe
Message-ID: <20261130-strong-practical-mongoose-b14bbf@quoll>
References: <179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com>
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
In-Reply-To: <179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> When a board enables CSI0 or CSI4, the first shared reset deassertion
> can return -ETIMEDOUT if the RZ/V2M CPG still reports the line asserted
> at the end of its poll. rzv2m_csi_probe() ignores the error and can
> register an SPI controller whose hardware is still in reset. Host
> transfers can then time out.
> 
> Return the reset error through dev_err_probe() before issuing the CSI
> software reset. Failed-probe devres cleanup releases the resources
> acquired up to that point.
> 
> Verification included source
> inspection, an ARM64 Renesas defconfig build of the driver object,
> git diff --check, and checkpatch. Runtime and hardware reproduction
> were not performed.
> 
> Fixes: da235d2fac212 ("clk: renesas: rzg2l: Check reset monitor registers")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/spi/spi-rzv2m-csi.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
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




