Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129944;
	b=cxGZEf1I0bFgX9pUyqMEKKdmnLSVzM8vGRKFvlms6OUwIUVth9UH+ycGGnf0dGWa6ScZ
	 Q7ij/Sn6MoONBJ3IrS7rVv2JmZfDeDQkVBig9dNToS71ICZPt01qYAkqc3244v8kEiO54
	 3Hna1p3F9OHsOMpYe4SNs8aBZC3pR3IIlapCI4xf5c5PRdHkcTKx5k+OF2UwKLV1qSz4Y
	 aFM+WCR74kQOhHXMwue8tc/hMmoEhuYHSMAEKDYFZ5NuLYfa54GYpSLAYawUpAoVVMuQk
	 egyFDgCmkOtgbLXhZhbJwOJvFfx68u52xqbg4dKsKC4xk+kMpZEGhb0WESErOzx7lhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129944;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M9FOHo9RytHuFFMfpXTYnEcaIzwrlrrs/VAfq/TPIA0=;
	b=d8VPeIKiSRueZML8UFu6S1YbxvgQ3Agx6La+56A14d0ywTs5PhsiPHMgjpI+4r9zUZRc
	 I27OG2ulyijQ4sD4HPYT3wi01KRQGOZ7BewMb3uTu1qxu/OqHfekCx/uMmRoo3va7csWp
	 PDn+VMP/kMa3vWb2rND9AyTa8pmentI3ZyZg497A42vSoY/lEsmjpfE6SGF6MUyUpixXG
	 fgtyLSAuTLfersPf6B2avro6989NjGO8sGusw+y/FrzfX6iygladiNsa387zmA5DhxPNN
	 kkC942ZBpsHpji0qpbWyyrMi1ZMzQQkqsy8RmF/QOd1motkgFxWT5LNBicwU/Hu5yTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVylwzzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19359606A31A;
	Tue,  1 Dec 2026 12:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVylwzzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7611F00897;
	Tue,  1 Dec 2026 12:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129943;
	bh=M9FOHo9RytHuFFMfpXTYnEcaIzwrlrrs/VAfq/TPIA0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aVylwzzMzrzC1jfEqc8anXzaQcRPTEK5iitxxg9rpDn7jeFgYGTNVOGO/7VQHKOt9
	 B1HObRrWGOkZlusdzwn3N87KccK7QdjN1NYhVZ+Y4IOxuh5GifxwrQRuCMuDYAgeL3
	 PsG6anFnotG1ckJMo/XQPpJ3oS9Rf1jSXvhX5LWff4+MfDl/qRv23RW+fgSNqcTZV4
	 lA3uxU2oGA49I3M1DJzHdaCdPsAUqVUtf/fk3Qhfeut1GUxDb/1LjscJVBG7Cjg/JF
	 L79aYpRLd+RN/4kp5vuT66ox4FghavlibNGdtcTiVzDKThMZV5am5FVYWB6RhNMsTL
	 I0HRDbhO44vMg==
From: Mark Brown <broonie@kernel.org>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Thangaraj Samynathan <thangaraj.s@microchip.com>, 
 linux-spi@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261129-kbug-l032-v1-1-1d8c3bde584e@gmail.com>
References: <20261129-kbug-l032-v1-1-1d8c3bde584e@gmail.com>
Subject: Re: [PATCH] spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access
 in PIO ISR
Message-Id: <179606569870.253439.7106441807684641221.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:08:18 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fLtAd5M+qwTdnzWRm8dsYvnW2ngmJcswsfzFLMdpImQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5jky9Y7WCfd/yHtW+00HiF+W59JRq9Lpkbe4n+x1jP
 9S0MUu8o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMRjGH4H9k2wUGk7Wv4h3UF
 i3qCK4718UXtnnelUzd41c/Zjx9frWJk2JHMo3gtxXJRp5PPI20exqTFi+8UpzvZn300mS09rvE
 lAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 22:04:59 -0600, Anh Nguyen Hoang wrote:
> spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access in PIO ISR

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access in PIO ISR
      https://git.kernel.org/broonie/spi/c/90604af82e4c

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

