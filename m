Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128019;
	b=Fcl01rrkh5j3QqEHo3mGQ8CM6BPXSJmBmmwceVueoaKdDqoyGAKQXPeXrYady0I8DRYp
	 4o8njW5JKZiwHmzRcorGdvGIZ9jPZdX4lPgj/dSrp9TZa7yM5GQSSzZ1FNVVOwx/VIyW0
	 9QtbgiBg0bPZnr+EJkCuwqbcDPpKCdI6zo3j2xHzOv7SnSrtn29FHaclT7KPKYpQ/lyWE
	 4OAk0PlFdq/tYRfDRqw53ulXgT2DkaN/RO5akjSfyu3RDoCv5W4kjuEDxi3ptWb8neWhW
	 Un69eyJbbop8i8EpqUM1TRr8MrY4dtlNkN7+gAdgsKI8ojzs6fx0VMWoIGOJ8B+TT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128019;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rjcui7JUX463YiwN5Cukdug6+XoRb/dgo4aFJGNvyZc=;
	b=ECmuPm/zVQmH9DtL7WyewJMYlRMIYrcnuEKeNOhTRf6ZoHQtsuffqfSIpggigln7HkTS
	 o4gTk86IqLAGrFD6xkuJMoq0dEI4YHVeth0TjI0Pm5Nv47LRfa2IvYSMECPDLCJqGQK9A
	 2DsxzLIlQGAhi6mfwZzd4pHx3IX8NsVoWYEkFCfGHryQUKJGgR/VgqxagMvZIpuVJZC9P
	 bi8+lvL6y9bCl2x5E1fSEdA3fqBupZL7WZtf2k6XHWSKK3qUDE1iCfTzOHJuBhNyLXVI8
	 kEf0D14iwo0RFiRO7r3u6ncP8/JpVkzOq/qbINkMU28d4P1e8PUl4HXKOubMKoMlQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHwj8UDe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894C2606A31A;
	Tue,  1 Dec 2026 12:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHwj8UDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825E51F00893;
	Tue,  1 Dec 2026 12:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128018;
	bh=rjcui7JUX463YiwN5Cukdug6+XoRb/dgo4aFJGNvyZc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IHwj8UDeoC41br7Gvpehh7MnNuUGD/FCxBxk5HNk7xvrcq4tbHthCxcdTQqFaO/oX
	 r/vhkGOK0L4dluATcGH6zJkJWXTMXk+4GLPXm+DvoN2+dLg1kaJKTIByYSInxf3h2W
	 Hx5r+qL1GuSEPePS0YA6ifRIuHC84N0ty8qoRSfePyEjbZdiIxsQ233WCaaUptjezQ
	 Pvm2C8MAGa3w8eFMDK5+/gbmO/TKE1cjr58o8T7SLAwMr/ftO5chnakOGU7lR+2P30
	 /EZPVlCvh+2aUoaun3hWAtPQci+ybhRoriX3cN1K/H4egoJ46WSbxjW7NTTSbNZq8x
	 01KZGkOb2KBJg==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: sunny.luo@amlogic.com, xianwei.zhao@amlogic.com, 
 linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132216.83127-1-hppiscas@163.com>
References: <20261130132216.83127-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: amlogic-spisg: select REGMAP_MMIO
Message-Id: <179606479024.253439.17067810812973334932.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:53:10 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1090; i=broonie@kernel.org;
 h=from:subject:message-id; bh=cRheAIMZRT+5fOlPK8/lhiC32pZ5Z3Nut4r6TZFC36M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59vLPqXacZMIXruex0nvHPOWfP5gC9Yus7Zfrrjt1d
 drv7PilHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIOh+G/6ETCxdfvL1UNblN
 4cjb68VLdBK/nmmeGfdds0ukwlbQ6hTDb7akhDPnRKfftWM52JujL7+17Wuv0woviQfxgbX2ofN
 W8QMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:22:16 +0800, Pengpeng Hou wrote:
> spi: amlogic-spisg: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic-spisg: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/af42f464b8b9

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

