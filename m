Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642858;
	b=YHAgZ94g/tthHf2KRZ6W14z76sZyGi68u/Z81/T4wJBY/64mlpvd2ZHa4gJx6cZZo+Vf
	 Lufpr67gxWnSmV65s2uhCTEy8bxfDlO45c8HoH3lFkzxUOL8DZ3cN/XDohmnIzHbNXRHd
	 Ze4FqjtiMFu3iFusNqrtl1A8hVZpXiOxYv0IGQApXZs23TKXXtZsiE7hRg3qQP1D0Pqrx
	 SbXW3CXQrnjDACVjsfpzQLGswWradpNZfQMrq5iwG9E4JLFiGFuw1O+rx6+qTtMiIDJ9n
	 Xuk2tDTa/c+yDNRc+cjFa5FBZIGjuH6Usz52TN/Vkz17+AeQYXrWY6ESwSAcPjWoDwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642858;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=FtaR6H06DI5g4XM9uAcUZ/pnKf9S+9nuF49YeX007K0=;
	b=glSoWuDx1ugWVVJc4hej4ICrTKv4OY3jDInjApghfLlaC4bKNZu6LY5s1gf1jpwBx4ug
	 IOO7YS7/ZdSUWsYEpTr5HGyZOL/lEH9qpMVEKyHHd2pzgdt/cJjI16NyAYcVewdJZB1uG
	 1biFb3mfiOPCt4iVKvEAH3qU6LH3ENWY2/AknqYS8V8NwFQb3HjL6kq7muE+TG42m8eST
	 o3peTyiNcusAFaCcGoQCV4B8uk2Q59ZBe/btDHwvkzEXtVCU0jcWlNXjDI4np3gMeIRpr
	 N1IB1UJefDX1t6KPkDjO8HlAo6+uUCJbZ8FJL+okahhdbPMVEFyyOPXhgHhgkUzUrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+dbp6Ts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD94606A31D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 11:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+dbp6Ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8F91F00A12;
	Mon,  7 Dec 2026 11:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642858;
	bh=FtaR6H06DI5g4XM9uAcUZ/pnKf9S+9nuF49YeX007K0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K+dbp6Ts8zagN/t7jlZsp0zb3qPXSi7kr0/L0gf9CIPaiQugP4cBnotEa9QCiJHtD
	 iz7bij5svvSEyL9AY/L92VPLx4N+/9Z4fxsSB85DXCn9pt424icT9OHtHSkyfVgsXN
	 JQZqbW10v4pWaTPMKilHEiuJPuazwYVwWfRm6MYnY8c3LcpK95fZDAVoXQFagu6/Iv
	 lMSFCX/NC7NPvrS0XOdiBzUiiWENQJq5hdkR1gHw9jMGh8ZkEVFCoJQAPcSaR8Yh+n
	 Ib/isQ+DvLq7vY8IXUPUu18vxpBC1OhFX5BSXKw/SyU2fFU1ApC9ugJiRUKqF/r7tU
	 GFIsmZef9+51g==
From: Mark Brown <broonie@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Igor Velkov <iav@iav.lv>
Cc: linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
In-Reply-To: <20261127-b4-meson-spifc-div-round-up-v1-1-e927ca0d0c8a@iav.lv>
References: <20261127-b4-meson-spifc-div-round-up-v1-1-e927ca0d0c8a@iav.lv>
Subject: Re: [PATCH] spi: meson-spifc: round the clock divider up
Message-Id: <179639399161.164407.342091453224860828.b4-ty@b4>
Date: Fri, 04 Dec 2026 14:19:51 +0000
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

On Fri, 27 Nov 2026 04:55:38 +0200, Igor Velkov wrote:
> spi: meson-spifc: round the clock divider up

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: meson-spifc: round the clock divider up
      https://git.kernel.org/broonie/spi/c/e547ac8cabe6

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

