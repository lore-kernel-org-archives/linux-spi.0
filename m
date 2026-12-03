Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386830;
	b=yetWzJ2oVgx8681y3bq2zK5J5pvpcEw67CRUOSUFlWOJyQMlSBMaklR4dpFA3gAMXe7E
	 FY80pow/Ix6XmsY3eOxqbTr2Lb//5QNInUVT0sigFkxkK53vWRJJAz1jiFVsXEMvRPA75
	 LvZ5hwnBEiKfcP5REJivn1XdGtUVoSKQqcU78nqpp9KD3pK9Fr9T303+j9Zoe5purc1Ei
	 Z4aYQnBQOzedOUhDDbAedARENIaX8zz+9PuqucO6VOv0izQK6XtMjCXqOqDUVj5uCJL/Y
	 MY6gjwlhOYybxFmYipxoNwWn3tp0bXAd21qhyIOCC9V+vXk+1f2+Mjt5So1ou+TYThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386830;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=vyHzrjvo7QiqYI9hupKfM2VIybycz/9dLlsjn5zz22Y=;
	b=Hm/PPfvwC4VD61tv06yZJNDEU179FsKQ0EV4vCs4mQLY7uhwrQ1kFMalQL0FfVPx8/Ml
	 wIFdkUIeiPFV5CCY2PQEGdNQoF2g483ltXqAxbs+7A2gKeAO1LAKjFjLLZowRCIxv4zBN
	 8beQIrXp9LkPSuWfsREX/HvxH7tsI7Jdt6rGiEtMigYib0rjGkuqs4Lp2vH7u9Vmc/T/k
	 LLXwgLj3DyuDEVTgyhfa2WovSv7rEs6PHDAn09p/AsvtsQ++5SJQx70FOMTLWMsSkuYfR
	 GWoxGLhkrBpB7SnwkVe6sV391xfV8gmdS5aTkS9mIN+1BujOcRtF6UWlmJoxnQsHaog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESbj7kV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC2E606A322;
	Fri,  4 Dec 2026 12:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESbj7kV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76191F000CE;
	Fri,  4 Dec 2026 12:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386829;
	bh=vyHzrjvo7QiqYI9hupKfM2VIybycz/9dLlsjn5zz22Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ESbj7kV675TxKduaazMubeEhx1DhIDgoXfXMDDS1+oXJndHV4uE038n4aH04Zhs5C
	 ifDhq4nqbxjKjZjo9E/RJuBREQ/IBVa95AaEIukcOGE9+ju1cYk7bZr53rNMjSpQSE
	 B4FK2OKvwU1tqvAN9OGXu3HPDKccqNTkCveh/oP5DSQvFxHCHmcq2kLtzJNhUVja/e
	 BDLl2b4lPMBmm1oP1nm1F0vgE0JnnxkmRahM9WEJCzwfU6BC8bAeZdRPf/7Xab5fCI
	 a7HGX3olI8tr7+qB3442/qXnusXwGh+wY9hroTDX11Y2/huN8ELQpqKFIzbhTwTTrW
	 S0y9q2Z1iSjpg==
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Anton Vorontsov <avorontsov@ru.mvista.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Chris Boot <bootc@bootc.net>, Chunyan Zhang <zhang.lyra@gmail.com>, 
 Dhruva Gole <d-gole@ti.com>, Felix Gu <ustc.gu@gmail.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Foon Tan <lftan@altera.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Gabor Juhos <juhosg@openwrt.org>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>, 
 Graham Moore <grmoore@opensource.altera.com>, 
 Grant Likely <grant.likely@secretlab.ca>, Han Xu <han.xu@nxp.com>, 
 imx@lists.linux.dev, Jayshri Pawar <jpawar@cadence.com>, 
 Jisheng Zhang <jszhang@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Johannes Thumshirn <jth@kernel.org>, Konrad Kociolek <konrad@cadence.com>, 
 Linus Walleij <linusw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, linux-spi@vger.kernel.org, 
 Murugan R <vadivel.muruganx.ramuthevar@intel.com>, 
 Orson Zhai <orsonzhai@gmail.com>, Parshuram Thombare <pthombar@cadence.com>, 
 Pratyush Yadav <p.yadav@ti.com>, Ray Jui <rjui@broadcom.com>, 
 Scott Branden <sbranden@broadcom.com>, Suresh Gupta <suresh.gupta@nxp.com>, 
 Tomoya MORINAGA <tomoya.rohm@gmail.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Witold Sadowski <wsadowski@marvell.com>, 
 Yogesh Gaur <yogeshnarayan.gaur@nxp.com>
In-Reply-To: <20261127153158.2969573-1-lee@kernel.org>
References: <20261127153158.2969573-1-lee@kernel.org>
Subject: Re: [PATCH v2 00/10] spi: Fix DMA, bounds, clock, and chip-select
 bugs
Message-Id: <179632041483.72655.9340505845712827654.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:53:34 +0000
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

On Fri, 27 Nov 2026 15:31:03 +0000, Lee Jones wrote:
> spi: Fix DMA, bounds, clock, and chip-select bugs
> 
> These issues were reported by Sashiko.
> 
> This v2 series addresses Theo Lebrun's review feedback on
> cadence-quadspi (patch 06) and rebases onto spi/for-next.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[01/10] spi: fsl-cpm: Map the zero page's address, not its struct page
        https://git.kernel.org/broonie/spi/c/52a59f65a90e
[02/10] spi: bcm2835: Store native chip-select GPIO descriptor per device
        https://git.kernel.org/broonie/spi/c/f3ca646dc670
[03/10] spi: ch341: Limit transfers to the hardware packet size
        https://git.kernel.org/broonie/spi/c/8bde9cf59840
[04/10] spi: sprd-adi: Do not copy uninitialised data to rx_buf on read failure
        https://git.kernel.org/broonie/spi/c/f2302b1e9112
[05/10] spi: topcliff-pch: Advance tx_buf between DMA chunks
        https://git.kernel.org/broonie/spi/c/0accb66ebf97
[06/10] spi: cadence-quadspi: Validate num-cs against CQSPI_MAX_CHIPSELECT
        https://git.kernel.org/broonie/spi/c/c72b22856d2a
[07/10] spi: cadence-xspi: Zero the tail word in m_iowriteq()
        https://git.kernel.org/broonie/spi/c/706029b34742
[08/10] spi: fsl-qspi: Propagate clock errors from fsl_qspi_select_mem()
        https://git.kernel.org/broonie/spi/c/9d00ac50ec8c
[09/10] spi: cadence-xspi: Advance tx pointer between Marvell b0 chunks
        https://git.kernel.org/broonie/spi/c/59c0deee0a5c
[10/10] spi: cadence-xspi: Skip tail read for qword-aligned Marvell b0 receives
        https://git.kernel.org/broonie/spi/c/a43aa75bda32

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

