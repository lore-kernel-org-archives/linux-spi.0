Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129947;
	b=Ex+hScoI76y42C9MKDzPxnjmIESbY9MWO38cYgh5sVFz5mCXC1pWaNw+eqGa/MbQqzvc
	 rP7DsBSa4t3KNrc56ToLe9RSuAwYqxc0rzqYy9JD9tEz3VW5OwD+oJoJ8/zcalSETIfYl
	 oR+6TX2zBqE+biTv7mS1VxUIOHAPcFsGJVlFOWiVfZMjvgj5iYM2DgK5K7z0BI2ZqgO2C
	 IQqaEDVjUDQFOiBTXag/J7t2x3DBxCx5Eqhi0xVsnyylLjPSnETZ6lSlKLYMWRCWotN1U
	 alYc/tR5WRPQisc96PE70cIIGdCkRLB5t1q4dufB4zkVJIu3Tnr+lg0KsO8zlYH8qiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129947;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SVdK/ZjQKAjOfKTb46F+fYqFo2IJoGF+uAe+HWMECxM=;
	b=4hDHZJabLsXFKHOODs/Mg+QXXhH+q8NpnXfY+UmV7DrE+kgeXvq2QUbRvzQDZx0HdLsi
	 nA2FGvw0Dvp4ibmdBLk/KkI/NgWHlEgiwzfxgFmTvCCf5f91dSUICt3KDFcG/sejFYUhC
	 acIvfTr81B2pY5k3TkTEeKL4RSVKNo+WZyQFaZcQ2xrr4SruW3FL61SS1i0KqFpWRIQ81
	 HZhJgIdI2K73FIzfMXzWr5cifjQ3D4IsT/X+6iaOf/erNdzxa7vDedmFvgb8kpRltNaKU
	 AFjnE5DhIR7CDtZlw21omC4cNVSIiSpvF4+5Ke+hY8VAi6amWvNtoC2X6jbpp4otN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfJaqFit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F61606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfJaqFit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF7F1F00893;
	Tue,  1 Dec 2026 12:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129946;
	bh=SVdK/ZjQKAjOfKTb46F+fYqFo2IJoGF+uAe+HWMECxM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DfJaqFitc3vnW+hx2FafIgvNXJTj7wOavr35eQTkwUoBGOfkulin6GXh35zxv/3ah
	 yUPf0dpBWgToLXEohlCDv0y6ZgqUZM9Mz5SPSXSITEoeQnNHrXzL0KbFZI3Vm5EOoC
	 +pojFDuaKyTvrBIDScWkNRIC6rFUIqrid8tpXmP6Sg3DQc3Lz4cvoB7rXJJaFv5j+T
	 NugdLHhVyFYp9VS+MyxysIJiZ8NW6ApmI/8MR+udBAN/pI2bQcJ+OjJ56sES2lcnZG
	 LEZWVVdoP7iFOWzlrZHZ0CguLgbc4xwhmiFwY2frvGrIGUTHQ3WPklDen/W0wGR4B+
	 GXndXYiqiVedg==
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com>
References: <179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com>
Subject: Re: [PATCH] spi: cadence: Fail probe when reset deassertion fails
Message-Id: <179606685575.253439.16278654266723233245.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:27:35 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ES9Muyr9JoD4oz4h0vZT1FSs65PmAt0SZhV/N4xMyuU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5jswwLOkQ2XXv8vmPWt2f4hR/TYptjqxrMorVEZX5c
 J6jYeqFjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzEJoHhn3FEDHOFjGdQoF6L
 98QFV735Z4RJX4/R4NTeZdHM7s52muF/9NepFcVRfJubc7XcJyTvvpG6j5N50eWU/83bk/Okl3z
 hAgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> spi: cadence: Fail probe when reset deassertion fails

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: cadence: Fail probe when reset deassertion fails
      https://git.kernel.org/broonie/spi/c/fc8e49a1e6d1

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

