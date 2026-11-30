Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=IV3mJoAKs8WT3C/A6a/LAyrnZbRzRMrJLHmIcZwAgAfIbQeLoIF1aDyPSPc5+pbCcYBE
	 QtvrKRqpnvXumhNhdcJqSOMsKAOYA1pFrX5tc+SpHhFiN7hyopq0ozUeu3Z8Y4SX7DngC
	 BszkDPsyvuyW0UxqR+IP/vEP7fD+EZJ7qdsFYk+GH+Blt9V+nq4MMk0fwig/tZXqSJD1/
	 igp9ide89O5r3HpgGiP0RGonHG9NIvmYebN1J1kZrZcHHrmBNzNBef6YZdeM/UaSKHoKO
	 cYi0p4jyTne6GMFCVMzjPUBnjo6jmIx9oauxFPRIt1N90xh7G9F31tXyywy6+xLKvNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XN28KcdntO/aVHHVS3LhEmJvQPNuUy08TG6SVr2BuOI=;
	b=vdR6VbC/+kZGyDXWw5Ci1NzD+tiIfB2dL6RHZFepZeQ3h4jyiYDc2gT3r212IKnUXyg5
	 +l6zhzNVyRvAoZ7taPHqRz7PZPeigKY7RvWTy4c0Od1rvpHfEqeGYGQx+a+xs+cQm+7E/
	 A18oiqfSWIeAsOsJHis1FwW8rkFbMrirgN+Be42yE79vOC9BhSdt5ve8vhfr3yrvOfFe3
	 oPGhZFCIHf87waOxaT3818nsfKt72Oxd2PI9oRoNSo/ClOHjVHAqzwodQKpyBeNYgyp5I
	 vvszp7EmO9P17QZ1f4COf+BiY++nZtZh1PDCJMZ5gqqLPdmOXp4AR2H5X4Kkz0NGxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5mwIoRP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CAB606A31C
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5mwIoRP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE201F00898;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004711;
	bh=XN28KcdntO/aVHHVS3LhEmJvQPNuUy08TG6SVr2BuOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c5mwIoRPGFIY7ebKklTCbdDrX21us15sgyMSNDPN6MwLMByo6+1gSeEsIc0FCKOAb
	 cwnjFlkGUIDRwXdyyioRcFdFNbwi3OfwPIzaNd/e4kxKZoyDWVQ8Q+PmVgANmkIH/Y
	 p3pKiLwVXdhwH0+v+OFV6oMLJj43GLb7gCpE1vBeCZeufK9EKB5ZA+tXLMPYpOx4VS
	 RQ2mgGBel3YtJgrHRDl2E2dkshKMTOnIgo/L3jf8N+XGJTj3Zxx860NKtv7nH2iBQd
	 AuDuSz9j3AkgWCq55AfN1B9HRAFVxkMmEgzlrJUZaz8kjGyeOvGwrm0rA/+Cunj251
	 ss9GQPO4pisXw==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spi: cadence: Fail probe when reset deassertion fails
Message-ID: <20261130-curvy-toucanet-of-dignity-ece9ec@quoll>
References: <179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com>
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
In-Reply-To: <179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> A Cadence SPI device with a named "spi" reset can receive an error from
> its reset provider when releasing the line. For example, the ZynqMP
> reset provider propagates firmware errors. Probe currently ignores the
> error and can register a controller still held in reset, causing host
> transfers to time out.
> 
> Return the original error via dev_err_probe() before accessing the SPI
> registers. The resources acquired up to that point are managed and
> released on probe failure.
> 
> Verification
> covered source control flow and cleanup, checkpatch, and x86-64 driver
> object builds with CONFIG_RESET_CONTROLLER enabled and disabled.
> Runtime or hardware reproduction was not performed.
> 
> Fixes: 6cf3c0f84d40 ("spi: spi-cadence: Add optional reset control support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/spi/spi-cadence.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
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




