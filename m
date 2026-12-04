Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648200;
	b=Wdor6B9l2/CcQIgAjIjOU66i1GGbL4phWpATbI7cJw2uBHIdUYg4RIpntQj48T3FknEJ
	 uqKVQ3yLxK7vj6sjwcqbqcks+hlEDEN5HuO0EfacaVl74SnHJHFZEwJjIfGHGU1uU/pvv
	 1eobhaGp8pJugy+leJw/fRImXRpAJtn6nG5AY15MiFLxyu9eMh1e0Ed1LcWYwIFhAxOVi
	 PNnv2VxlO1MgX7hLbX7H/lr8saz+XGVUL+6G1dACcjv2ox4oLn8nDhsLcewpS6SoGwsTD
	 /4GgPrgKgr5V9K7p0Nw8QweKluNF/oEUtcb00AtTKL9sw16/EleNlcjKPRFNANtpc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648200;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mRF/kkGnx5VQdQSqOXJPk4ciILqXlhriQAjIztDeXWI=;
	b=Gxz758H2DbUvgymoVXCLSL/9qmjvtdbgBCltz/P/MXWPS7gZvd9+rtbxWrE7RmFvr/Q5
	 etSdt5UN50o9iMDWtwMXfWMjUOC6uLZibTWezHFC0VmJrWzzC7CBhhqR0FHviKXvE6SDF
	 2nFLl44CKEs87oGYBUQp4fglVo1i9Rf76/AaCRBuZWbhxBBvmyoJvdM6tMyYQ0nr5NPXH
	 quMqehvuCRjNDV/BHGgTogciGEDCWGqOC3w/8inZL7QalACBmv0ABx1dch7UEcovwu0OL
	 Gd4Ddx7q1IB7j526Pq5nMUnVXShaJvZQfgGbjf+SgETeJim5gHhRX7VuGREvjSh8VEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnt14LSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10180606A322;
	Mon,  7 Dec 2026 12:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnt14LSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B472D1F00A22;
	Mon,  7 Dec 2026 12:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648199;
	bh=mRF/kkGnx5VQdQSqOXJPk4ciILqXlhriQAjIztDeXWI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hnt14LSgtfK/H2ChTkO9m6Bs1WHPDtMwJ/kJNLPg/ASMIA6T0HJtFAIDn/mVBBbti
	 JB2uJttQv7crsDjRbhRhkSsxqrSErZAQSEqzqw/9oSrFqblgisNq61AK/ZM8OCcrSC
	 BX8O+oa7Vb5xdBqk01Vw6zW1dxGwO7QR5LZy1zsyKGUwZktIEP0Te07QbjvVvtGq+Z
	 OMXqskGU7bX8duPI7leztw8fVCq7TVr2ijJ+ZzNHW3+zaczS80FiJq1s8oI20t6As4
	 uAflmhCCmVm8TfZo2T4SkDoY+/b3Tgs6/bKOu3Y81qSjKuqc5REmGBVqvuIey/Ox+9
	 32QTlAacOkHGg==
From: Mark Brown <broonie@kernel.org>
To: Binbin Zhou <zhoubb.aaron@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yinbo Zhu <zhuyinbo@loongson.cn>, 
 Huacai Chen <chenhuacai@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>, Xuerui Wang <kernel@xen0n.name>, 
 loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-spi@vger.kernel.org, Bingxiong Li <libingxiong@loongson.cn>
In-Reply-To: <cover.1796005812.git.zhoubinbin@loongson.cn>
References: <cover.1796005812.git.zhoubinbin@loongson.cn>
Subject: Re: [PATCH v2 0/5] spi: loongson: SPI-IO driver for
 Loongson-2K0300
Message-Id: <179640966005.164407.8143107641004101651.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:41:00 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2053; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iEXumyI80ASgf0ZhtVmzU/c0SV5sWgYHiq1goBSmupw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1rJ4xd4yuL7t+aVbS+wZU2acsy5bnJyjcM1e/9XfF
 S5l37/ZdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAikQsYGVb8qnmS5C03OfDr
 9YZHIkl3dPazWtkfnKH8amHe9+Bt3fyMDO/nmP5Ztl/IO9TIKeKbu5hgua3HpWfquzpDunewqv5
 TZwMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 10:32:59 +0800, Binbin Zhou wrote:
> spi: loongson: SPI-IO driver for Loongson-2K0300
> 
> Hi all:
> 
> This series adds a new SPI controller driver for the Loongson-2K0300
> SPI-IO blocks (SPI2 / SPI3). On the Loongson-2K0300 these blocks reside
> in the chip IO address space (0x1610,c000 – 0x1610,ffff) and only
> support IO-space access; a separate QSPI controller handles the main
> SPI pins on the same SoC, so this driver uses the dedicated
> compatible "loongson,ls2k0300-spi-io".
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
      https://git.kernel.org/broonie/spi/c/95d4f0e78e12
[2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io compatible
      https://git.kernel.org/broonie/spi/c/ee9f90f47cd2
[3/5] spi: loongson: Add spi-io interrupt-driven driver
      https://git.kernel.org/broonie/spi/c/5f826b02881d
[4/5] spi: loongson: Add DMA support to SPI-IO driver
      https://git.kernel.org/broonie/spi/c/0ec25ae95f09
[5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
      https://git.kernel.org/broonie/spi/c/5745abe3ffe0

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

