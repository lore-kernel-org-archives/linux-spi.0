Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124223;
	b=JQ0bhN571FkuIcQH9Z38rx1cNwGqB14LAnhRz8s/izvvFJJlmiXtWHMtHAVxNQQaYEvz
	 8Z0+97Cz9nPtcS5YE89yhlVOSkabVv/wqg07S62DDGs1V7MX2cwCs4FKV0+hVkar9ceyp
	 TJbBFcRfLArya/KdrKMBH4Y4TP6STnTCnRAa9Cqk1rsWBWGKuJCDtNpIvJMv06/4kBQcY
	 2f55zTJOoCor2dlNN2OQncAPqcmnS7gftjiEFMc++JV2l3EBjk5dwMVWuXU1bm1ORqlCu
	 5odK48gP71wZprsBBwUDymlX6qibvZfPUF2fvR5AnztZYuKkrh61WVTVCu/B7ji3zhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124223;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qsWQrBwJGaoyJIAJcjZ5OKLaCjIpscMh2tesnEDsJJU=;
	b=08aBs0Nufa+0ODSaEyUxHV7luCHoYejUmLfGKwbXpJ4BbfIknTgo+trNAnttIG9ws6ik
	 8RRtgfl+rHQxC2+E5I6c04aEBdBdWpBgh4YuWsDClCLtY58qjX3PfYvtPoi7bUHfHJHHD
	 uhUvUgPPwInRstQ8pvf5teQ7pESeXJIy1euK5PpZlHw4fgs4kLhWzw5Znca9IFElDQseu
	 LKvv1a1tY5AglD/8P2UAu27PmvF6cRbW7D1gpPXox9PA/lusXqNbjy6QdMYEAX6Xj4Yyr
	 /mM/zxM5UTyNTsZtMCwVU0BLg+2+PoQ8bPeVh+W7GXXBvxKolDHfx/wTv1BHiAzjcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrnnJFtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4989A606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 11:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrnnJFtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20B91F000C1;
	Tue,  1 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124223;
	bh=qsWQrBwJGaoyJIAJcjZ5OKLaCjIpscMh2tesnEDsJJU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GrnnJFtPLJSbsdO2bHsnHTV0n0w7y+MM+lmdhquaZ8hBt4kVxgghW+FDBgyPxG2fc
	 hONnuE83EDWVFHFYaXnGu65Y1yaW+gVSiCCUgopZzW4m0y8p7kvpQgzEZkvBMf6AUo
	 iwlQyPVtTvXdfvRhsRexvUYnhF9w+vqCSUfWpR/pulrM5qNMMREzcWXRAdZTKU9TpV
	 sq5dmKbqOmJnJotbb6Cb2u+O28+R8LVQVCtP28/9mY++jtURgO9a9uSl+DgL9+VTdf
	 V5ZJ68FAlHb1Qn00nv2XokDDqTCroQALIFaZ+piq2g4pAbz3fbQyUBLYysT3Sg8KrF
	 UqCX00Pp5zYZA==
From: Mark Brown <broonie@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>, Jon Lin <jon.lin@rock-chips.com>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: linux-rockchip@lists.infradead.org, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261122174357.1295391-1-jonas@kwiboo.se>
References: <20261122174357.1295391-1-jonas@kwiboo.se>
Subject: Re: [PATCH] spi: rockchip-sfc: Only use x2 clock rate on version
 10 and later
Message-Id: <179606142863.253439.5040003845705661346.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:57:08 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pJS8KhOxsINHRmYowuqaKQQcyWWTrbTGfXxhX6zlxIM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51tnsnRly5HHPy+eBy+K3fGr7H3fvQcO1Be6XFrAcK
 boSrRw3r6OUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQAT6fzB8D/iyUPlkkhtN+Hc
 UpEdnmwlfA43AoS3vM91+WbzzcIn6jcjwwLepHUH3M8y5cRxr3smuuIQy6QbBdFe20o2f2666OQ
 fzQwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 22 Nov 2026 17:43:57 +0000, Jonas Karlman wrote:
> spi: rockchip-sfc: Only use x2 clock rate on version 10 and later

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: rockchip-sfc: Only use x2 clock rate on version 10 and later
      https://git.kernel.org/broonie/spi/c/b8c25c09ea22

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

