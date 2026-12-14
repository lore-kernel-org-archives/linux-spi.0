Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268079;
	b=pppFJa48W9WhsbkW56XjbkwKx+xI5sojaeMNzg7rSok2LEdUcr5w0ElOB/0nEL2HkXr1
	 EpZijLv/g3wKO/X0zH4n+GijBhyGaH3Dho8HP2+iavBjsFNM4D0qyJtiv2RJxNdrhTyrc
	 hyEzE7M7tMSCJtT5ub0aVEPU+qegeaFrG5ZHxSpRQybq72tK5RDrf73XLTAJ4lC2f9P3a
	 scbjubmo71G7UriqurELbtKLm8729rbkuUpGwXaNBHuuuSS69c9amDwF3A18FWCM7Nx4T
	 oHP2EmU1ydfy2p7Qyz02RlgoYbpbsXewYnkmsRdr2ORCvdWE5DJp1X/v6T3KU04ACiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268079;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=veSJTZ3NBiInE9M1MXkCqCEwt8WP1PiXW5EzmKaZVMc=;
	b=2u0vhME3sV0swaC/M/o/Z27sSxkNXowHkKr+yHHlq7Y0tli+KV6mypzVbZHJ1SQNP+Rx
	 CWilvrzoaTbBQbCSKEFF5V1eYmRd3lCdAwKBS3aslNwyM4RdCf20PrniJXwBrNa4cKbFI
	 USdQkVmxjDSSwjfXrkLyDtQZf6DLUF3b6pd1mI9r7yQPXMwwyizYU+X1puDoCVu0IWzFp
	 uXuz4kEma2CH6fFeFbfMxF6mStj4akzzOcK1u1v0ypbCAgpEMBNQbiKDVjAqlpWta4VX3
	 TuS/Dw+mwaSrWfMHxkf56piY9O6J0JwRcMx01kEizyfU+p25ZXQygOgUa2U0S84uEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq+upf1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9282C606A32E
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 17:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq+upf1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A491F01566;
	Mon, 14 Dec 2026 17:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268079;
	bh=veSJTZ3NBiInE9M1MXkCqCEwt8WP1PiXW5EzmKaZVMc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Rq+upf1fzxx8whWL30wk+2K2/rfIYSoyr+OSVuJ9VEvpftuST7N66CmjoxJZ+wSNN
	 nydSc+maWSKpfo8MU7TQ34Be15R0NN+S/OMZnFA3sQ9r9buypNLsWdrYrn05fVo7s8
	 Qj8o4lusW5VM8IKCcleed6iqfUoXsUQwDDJWCWhttQPX37paQ+h99aDQDdkM5KqN6w
	 q1IpNJDK8MS5X79fpbgaELROyAl1wKqGt+aRd7NpEOkKdJDirPV1MLQZvG8wxOw7i/
	 6G4WKK0OcdzJRucEaX//JNMQXgKvxSyMJfc3c5UtdPnXmGQNpLAXgD6lxfL3VPYLYg
	 HvijkLjhFPkSQ==
From: Mark Brown <broonie@kernel.org>
To: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Witold Sadowski <wsadowski@marvell.com>, linux-spi@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, gregory.clement@bootlin.com, 
 maxime.chevallier@bootlin.com, thomas.richard@bootlin.com
In-Reply-To: <20261209172426.209444-1-paul.cercueil@bootlin.com>
References: <20261209172426.209444-1-paul.cercueil@bootlin.com>
Subject: Re: [PATCH v7 0/6] spi: cadence-xspi: Add support for panic mem
 writes
Message-Id: <179725737956.34690.18412499896582086489.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:09:39 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Qz7Hs0JiF2YccXil6YOq4nznUMRYTnQOL+Mx9MzZzD4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVlLI37GgVu75N5tXa3om307YJNyofbzHjudD87szLH
 1cVdBaf7ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEzK0YGbbn1S80nZm5I/PQ
 lsx26byt55T990huKHNM2lC57XAF7yFGhtnz/QWWnF6keUFJ7ZDWx7lKKssXWfzpva+f3NRuOeV
 SORMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 18:24:20 +0100, Paul Cercueil wrote:
> spi: cadence-xspi: Add support for panic mem writes
> 
> Hi Mark,
> 
> Here is the v7 of my patchset that updates the cadence-xspi driver to
> add support for panic mem writes to a memory partition configured as
> pstore.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/6] spi: cadence-xspi: Clear IRQ status flags before each transfer
      https://git.kernel.org/broonie/spi/c/1ce48742ec61
[2/6] spi: cadence-xspi: Switch back to cdns_xspi_set_interrupts()
      https://git.kernel.org/broonie/spi/c/34a26044fc4d
[3/6] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
      https://git.kernel.org/broonie/spi/c/88fbf64ddc5c
[4/6] spi: cadence-xspi: Set bus width flags on device setup
      https://git.kernel.org/broonie/spi/c/f2069db467cd
[5/6] spi: cadence-xspi: Add irq-less support
      https://git.kernel.org/broonie/spi/c/b2a677d1ae6a
[6/6] spi: cadence-xspi: Add support for panic writes
      https://git.kernel.org/broonie/spi/c/4c797fc75404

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

