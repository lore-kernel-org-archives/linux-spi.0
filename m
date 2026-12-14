Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344391;
	b=lPeji7aYI+mUk/eKgAlweU61j1cUsv933g0FEcRe3lONosPS8YhQjpnWayar/NV5tWZj
	 6oKZ7RL6MnIvuNZ89fVq+Vj1SLnFluMWbNw8uXkaLCNeAC+DTFk7ewBuNSTtibR1sSuI4
	 HVoSvxpLIZI/BpKFWlfr72dvca1Vtq3WypoMLvmk1LEaRnp7oynHPHxLq27voKH+nGRHo
	 RLivPd1nmo0079j6L//ysADINrQXzkRFID8iYs2NSeazey0xUHYnDkbpUxcMLZcsomvRB
	 80RmapdYg/Sour2r9kaFkE+BFhrgWa+vN3zeTHfBb5IdJQKrUL34UFJjA9o81URUc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344391;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6x7e/z4TWb4nypPT1743rk/mL5ONn12Dkqg3z6k0Sj0=;
	b=DOGKJ+1xOAW4mqFM6rGVYxHrODmnm+zQtTAoeWA/w8kKBNc2bq98GaSLqXZm3Rjzf4WZ
	 3PPJY84Kc7XniSvsbcd3nVguWuPkmHcSvEoRFkhyKFHAefyfF8b+nY0H1NmPzz7tU6jjY
	 r049bz+ktuEMNhYrfDPCg4stClv4y01vqxAiqYqpSc1n4psaaQt4nbXWMZLzXqHHhSBrH
	 4kuNUhCvSYDEoChPRHgNAaxqgrxF5GDIEDK2i3ZJUW75oYX6Cf5FFJnw5YhM4NexuDDPz
	 Zok7bXi4DLBTRiEJ/jkTOO8ZAdrfva70yRmPCCzMGQDDpdTgqXzXQ7/A75Pq5RJFRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAlBngTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263D0606A329;
	Tue, 15 Dec 2026 14:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAlBngTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38DD1F01572;
	Tue, 15 Dec 2026 14:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344391;
	bh=6x7e/z4TWb4nypPT1743rk/mL5ONn12Dkqg3z6k0Sj0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kAlBngTL7gTdysQeBii5Az5eV7OpSccmVPiBxl0Rg2eZ+fwJEMwwYJePw8D4fxvvG
	 BqPlSXZxRjmrwBjRpV6nCPsPwMYzhyDt0YYtKx7Lk/27x767KN6YGfZYn6fMnZ776l
	 omR6LjHQl5ol8kUA/7hSENJaUUXhQUKmN0UwxZzDFq7KrCaPv3kIdku1E5q3t24B0Z
	 8Gwe6bdAvaiFYXoNTnaiqMxC8VQweDgZV5YT6nnvOfEfdeJvRHy6UY7pPsZOPkp8vA
	 A9ylEf/ywwrosSOXTwKK2eF2JYMGBGl6c9/tWGSgNOkOKqlzh5zd4P4uKLP/EO2Zaz
	 UncEpwcNq/S9A==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Daniel Palmer <daniel@thingy.jp>, 
 Romain Perier <romain.perier@gmail.com>, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Message-Id: <179727980660.34690.4208373318237993219.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:23:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1768; i=broonie@kernel.org;
 h=from:subject:message-id; bh=lleVVJyHQuSwzo5ASKE/JCFs+ipMfSCBk+Q322EIXRs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVfZo8jx4NX6rrOSldsd9lRaX0VJkaFR2zim074mOnJ
 zxIzr/YUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgJvcysjwOiZBxPGe0yK1W2+2
 nBW2LhN/s4ThUHVd8uIPHb5VdxIyGf7wd3+fzT//xtrZr/4qnJFdPVvHp+Ol+qlNATEFLezaxpH
 8AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 21:49:00 +0100, Angelo Compagnucci wrote:
> spi: Add MStar/SigmaStar SPI flash controller
> 
> This series adds a spi-mem driver for the controller of the boot SPI
> flash of the SigmaStar SSD201 and SSD202D. No driver for this
> controller is in mainline or was posted before.
> 
> The controller has two parts that the driver uses:
> - FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
>   per command. The driver uses it on one line.
> - A memory-mapped window for reads. The read opcode, the address length
>   and the data bus width (1, 2 or 4 lines) are set in the QSPI
>   registers.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
      https://git.kernel.org/broonie/spi/c/c2e5c613b800
[2/2] spi: Add MStar/SigmaStar SPI flash controller driver
      https://git.kernel.org/broonie/spi/c/5e184658110a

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

