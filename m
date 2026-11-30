Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129953;
	b=tXe1s9sD2YQiIuTuYsJd6ZSIkOu/m1YonIdzbippQ4g16FDoYgazbwgdWMuq0G/CsdKi
	 xet3xve/VWdjHzKtNhfVXYQfzLCrjtOA+xUP66Q3R9RZrx9kHxIAY+o2Q/r84Ou1oVk2D
	 Za489yrTzPNvWGbEKHuARAtQ6JWwG9FPm0sAzU5mdht5EJnaOiydKSkcRNDVlLNzhF3R5
	 M5UcCti+Kbdxb+ak0daFOTn+jXLXwR2RwF97Cdoat7jwX4hsO86UO8H6N3BOIrFjuuEsX
	 3NeCcE3M4bs4D+fSn8zyDI1MqGtSLBai5UFejLByiaYWOsLDqdsnXQwA0rcwwPlZIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129953;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0hllZg8OP1Zy6xQ50U9O+chC2BWdt1Hk4V+7/UTKF2c=;
	b=dURyaWac8M+3sIgntl4xwmcgykWKQUPSBbArEQfJN8+AM/Bfsour3zSqBV22PBZK5j/9
	 c8Svec9lsTDvbGeXAn+c1R2f7YCmkU8YuEER3voEpoL4OKvoQRZneIdo7c/DkEC91jXZF
	 TVFkMMR6qZGWebqmGiv56gcrKoDznDNlBYLvKPmofCj39Kkj53wFmRi0cjtGN2NhPxFLW
	 DkjFn+DfboWiB6qef7NPSIWp5KfdtP3uuT6u8ws8GDGqKHyJWxROV+xYEsYXRHS+LJhk3
	 ZHIuI+0432uNfZj14WPN1smcWq7Hzgi2xiSHI9EZXzeXZTrQNHK/p29foLSQo0N2MMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIBJwXet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167E1606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIBJwXet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB4C1F000C1;
	Tue,  1 Dec 2026 12:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129952;
	bh=0hllZg8OP1Zy6xQ50U9O+chC2BWdt1Hk4V+7/UTKF2c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SIBJwXetNZg/OZxyrRbkiBGondSpeISvni4FvH40vR7QLJ9Ds1zBIXdbVGQTl7OYh
	 bdfiu3kkWW9GBwXfxIJO2NguVeiEk51E2mmgh5FaYcPH++xUZOZewZX+CieyfObOTp
	 MBi34Wehil3bljAJ+AEW2EcyjRkbRp+GUMDYVbwcFqTEC/UR1EqrZqJEFTXjvQOLFq
	 6TS9YDQyLKtzWOcxGPFFxNRR3b03JP9sRZh7+YJCTo1skg1JhqXqzAVMdtH23pWwAA
	 WBC3jcbPoilzl+lg5mDHhLvXT9X0yAaJNK5s3LO5o1nx2U3hWA9TH7R1BpCl3JHsZI
	 oLfDElRlDM2ZA==
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com>
References: <179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com>
Subject: Re: [PATCH] spi: rzv2m-csi: Handle reset deassertion failure in
 probe
Message-Id: <179606678916.253439.17784412732747196115.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:26:29 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1126; i=broonie@kernel.org;
 h=from:subject:message-id; bh=w+pdFOUprVNk3u8yImtI6M3I6KMaEDhPfzEI9f/4XPw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5jsyrOJigfszOxeisLmvXlcyDjvz3ToQfvNk53yPm7
 qKsg1lJHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIMj/D/2g3z959s4RPzMmL
 Np9uncbu7cmw2iluUknv1+4ZhzT+VTIy7HoQfsG5Xaft8Bv+qK6qOX8N3l86kzCpb5L819P/6p+
 HcgEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> spi: rzv2m-csi: Handle reset deassertion failure in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: rzv2m-csi: Handle reset deassertion failure in probe
      https://git.kernel.org/broonie/spi/c/2866a2f91175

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

