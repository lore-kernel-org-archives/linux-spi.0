Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128027;
	b=njSgzsTBA2XGHhzNZc0XGPRjIIVtC74ejAfP1Ynyv03cr4Uod3avBMqKm4wcFLH1Mnl3
	 thGZ/RFVHqRVoz8qVq202GD7Sup+ME5lkAmRluLF9puY2BehS9dMzkA8c/mxxdM0MMmA7
	 HjrbHtFVkfDsCj0ku4r9zZRQ5QCWYlV8ydDaaQD3sLuKI5C1Wv/xhNzsxVtRD/SHcAiZk
	 5FCp7gSf09F2Rg9RBCGt+G4BCSXUeqhJuQe1bghQkrg/YuacKHpBWeExhOEWRX/z9uB1g
	 Nu/CJeLnLwT809GSoUbxSdq/+2Y5X53+FKrdmOmUYWXddQySNHfYsKsm1IyQvZj4v+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128027;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EBmZYF4AUNoFh6R4EbulRoTKbcNk05iQYQicNPfgHPs=;
	b=qpY9z+zTEWd21htL8/2+EYnqfJQMfPephC/5Y5+145wZfau1Yq0Cv0qEPvTR0H1F3xCK
	 gqwNRzwdxn6YOSzMuwdy5YFlPoQfM5aIQUeSC2dIx9UrUUFbImbXDAgqpxT+/8P++sGFo
	 WBIZFEy98etFni0tkQXSy027cFSxNz+uwH02gAHe4Gjrplh/uEOUGALYEjynstxcm0eQ4
	 cbl+eQjcGPtmu2l5pqSVanupLZUWSGJ8m1xLYN1IaF7GNavoHtVWs5uUBnX7VlFOaTE5C
	 QlWM+uDCcf6vJZ16SK37iRAI7u+/dziOpqmyWCi4W8sfc69fZUOU93pSznF0M5Cfd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhs7J1C7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB96606A31A;
	Tue,  1 Dec 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhs7J1C7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40AB1F00923;
	Tue,  1 Dec 2026 12:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128026;
	bh=EBmZYF4AUNoFh6R4EbulRoTKbcNk05iQYQicNPfgHPs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nhs7J1C7eCOorPLOANxmmYCvuAnUydh3fP49MZUy6moKWEUOuiwO/OHM4imFufxu1
	 qh5i3ZQQdZ3i2RmHXQunyJJ2vu7QpCtemVazai6dG1XtEHMvLGc4ttx/Df0TRsNhMC
	 YKjm0BYq1Lp79oPTeib0bB35iEd9YM+o5E7oEDU/lztVIXkvQFysxlfh/qMeJMcdZu
	 pwCyZFdDoZucpQj84fiUpYsGnjSs0FYfi/7doRXDAbVFt+u9i+mhjtv00cKkN7kBkx
	 tGWnNS4PZ9XGagnGaC7MTntFa+iw3I43HxyOSQCACkr0jJ5JCanJRarSIu7SYKaqiY
	 XkldoBo+frgEA==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130132420.83521-1-hppiscas@163.com>
References: <20261130132420.83521-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: ingenic: select REGMAP_MMIO
Message-Id: <179606439661.253439.4778303064287189494.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:46:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1078; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rNopkFMLHQZx3w9vnqyYB+iupM+eops0ghzkPiglOpw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59oq/s5d4pFvavy1Bu/HxqgqvL42pMwvbz51+1esYP
 vNRksLljlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkbycjw98kx4JZtcb7OPYt
 ud51SOReHa9Od/T28xNz7/PP0uRcdILhf86yetZp2XeulR52lHh6+dekXYv6lD6ZKbJwaYfH5V5
 vYwQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:24:20 +0800, Pengpeng Hou wrote:
> spi: ingenic: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: ingenic: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/71931295e69a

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

