Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816579;
	b=t/O3bES1nE77IzNXlSmbKUVWYN9bS5XBe55kIqK1j6/ek3+9oDY0bihnO2uskqjcspO/
	 nMianoLv3vWooVJ+e+f7GYtwEJOCCLErTUB8TTDd74T75ox4SdsyT+F/tGrCrUgX9/JEJ
	 Ju5llxkzuZ1tgpZTTHUHE4xqYZd96o9EgzHJ8vE4JM9Ps0V0Ls6PIUPCTU17FJ/JiKVNb
	 KMDx57wCOSFfDuKJngGMyIVrX9EKYB+xvXo1OYbmZDe18Bq/DgeXn0MbnWADr4iK3vDiY
	 ox2l+D0w/W7Xyt/3ygcTWdnr8nKxLO8uN9nYNpQ8ItzKGpvLK91VpRjW7qvM/rJLv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816579;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2lEHK3SKFdODgy4ZzeXCDnsU3Hhm/1oR5rRzMr0tquU=;
	b=wxmb5eAl37/0dritnDFlH0dOzHeTs5c8fooSCMNjtOmjwXlV8s9rOKnX/jXEDrmW56Vv
	 yFrFniDUJWcKRUEXb/2Umk12wlkDOQu8DxfNisODuGf2+b+Rc5XevB3D1eNsNAzcFXDrG
	 a/aXEx+Cz/SUSO1n5nA0bbhD8oEoJpE2J5jzBTvizNxmuE7ccplOK5w85CM0CSPrrEsdc
	 cNZUamN0RINKy+BAu7K2bYEV4CmHizp+eMPs/i0rLFtPJaEimbX/3xro0p27LpnWP4PYf
	 CTtRiPZ3ZjfJ431gMMFuqYz8+23hsRfuAblrdd8kki+YbHtronlBEmRyGZ4dijY8QrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G24bn//P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A564606A31D;
	Wed,  9 Dec 2026 11:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G24bn//P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBB41F0092B;
	Wed,  9 Dec 2026 11:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816579;
	bh=2lEHK3SKFdODgy4ZzeXCDnsU3Hhm/1oR5rRzMr0tquU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=G24bn//PgLi4JiZpbUHuLGItl/83UrVV1gs/89cX3EdfwhmAMNceP9exjpiEsGpZj
	 CSEmgjng6G3XclYdVW1t0jHZl+Lk0vmXVoF2Q+TDUbhUo76uKcaSCbOmdM/IfVg4ki
	 gMA2vRqxxzmVASktEptMR1777qcMWzjfUbqISGAZnzd7a56Oi3FZnuKlvJBlfwv/bz
	 Zq4IFhhA0TcUTYpXuYA2GbX2E6kc0nnACuwVY4D9hvjQTrPRgwEYoNgWaltEOEFh/p
	 ocVDNFBApia4yPn4OZnRtqOymFEcA0sw52tuxCEjoEIezIbYFCWhuk3pYXpmp3YM7k
	 +tKs1cCYbIhUg==
From: Mark Brown <broonie@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126062728.82734-1-zhiqizhangg@gmail.com>
References: <20261126062728.82734-1-zhiqizhangg@gmail.com>
Subject: Re: [PATCH] spi: dln2: validate frame sizes reported by device
Message-Id: <179675234370.6344.17253929668337495008.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:52:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1113; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sblke9yOvsa+62g5HLPKIIXnV7fdg4gAOVFRWhL96PQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7Q44F077nutV9UBb7ZDbg6+GbltkDx1+oPRccN2u6
 UsD3wat7ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBE+p0Y/sp4fgmNOnUr9dmd
 NBGdO7laOfMeC7/b0W28nznpQueqR3MZGWZdOH/9nM2VOfUvT6xxs79wu8hHV8PQtmFaOdulibO
 2SnECAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 26 Nov 2026 14:27:28 +0800, Zhiqi Zhang wrote:
> spi: dln2: validate frame sizes reported by device

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dln2: validate frame sizes reported by device
      https://git.kernel.org/broonie/spi/c/178b5bb51324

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

