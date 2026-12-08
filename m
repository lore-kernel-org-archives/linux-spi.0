Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693466;
	b=lVywYlKiE2EpPkDovV+InwuCXPe61qnJ7NLxMnxd+uWCZtHOX6ScINFG6y3tmiDqv0U/
	 fZeOZlsh4YrgVl9lMkJ6IF65FBus3/hITu2xXzvf2ZSLCx1ZeySTz7wwi4YtIVbSSbwq2
	 EKLwjXWnyCFEmeKORDx+FZKIzvq4ao1MwOFfrSThChirbdccFYUjjHYOoaqthcHKtzhlK
	 0XLyoIbPMxjYz7UuPTGjg1QBIpMhN+ew3JREjFOcYkbYBG1heUMZBLJaNimfvuOKoAXfj
	 M5zcwAf0tvQB3w0TAaX9qGqSwXHjLund4LlWlymUfmyycBQoVMeXFtdSoCCLe0n8MUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
	b=LXDwDgLpQjzeuYjKenEJIGt0qPzOItCoKF0kO67Sl9XpE32IQCQwfsPcgt4f4EGYXf7D
	 +diarGOmAGqF+fg6zb869Y0Zww+EW2Ilu4pEVQpZLKV6yfGOw/VhizXYy+pkHfCTpnI6W
	 D51CyCCzkGTd7zBnXkqxO8QgCeQqrDxWff3CJ4eFlkAKeAeOs9yjtxO1ZbqQlEqiRKGJG
	 bmAnoeYpzyIoLAqe1ucCincTSVrlE+8uR5JTaLI13MHiOqQ7vjsGM8zr6gt0dfLdDCoV2
	 w85ZaL7PkTS1Q9D3RpokGas/VVW12yTGRSaJcNgRrlXgvFgrXsdKxVIrZVptRnJaDpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfL8sHTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F38A606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 01:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F38A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfL8sHTm
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4488115a12.0
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 17:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693465; cv=none;
        d=google.com; s=arc-20260327;
        b=rlsByUf7ZpagMohNwVSOBlAXg1TE7+VvMlsTntLHRoWvbs9w5oT+etAQ5WSBdqWiVp
         rvz8NUc/v7YY+4Woyd/u+5yLEu3zLUlJty6ACf4UY4nDz5OfzZ+NmSBArUXeRogOwxp8
         RGu6KcAlGUKyTjHcM4HWPb2YecGoIZy7sRj0F0GUqig01P226UtCL545WhhnSu8YVVGq
         7b/Bak9rRsCcUC2eRi6szSDze/HjaLo38ScLIllY7jmEVSNXnMDKEsXeDpaoIkd4UcX+
         tOhJJJd5U8uPJYkewEXOqgrCGnZd2E7Orz0A/CXngpvo+A4BXHGaVRhi0Ny5m8C5UPw3
         wRoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        fh=jP0joXm6W3xu/I2bxbP/D4C9svfJAomyojFYXLiXwds=;
        b=bkxvvef71gUXL4Cyd7b5YTceMI+yp903vIMtu8NUJhXgCYEpsbRl2LSvtl+BBsoGwY
         g4U4tQ2XHzMWAle+TLGgP2+vFfCfFKuCVbPwouXGUvdEBWyluy2fxhATP5FjQga4YP9Y
         g209A25VoiHTyV7dIbyLa+YaDXNxneE8OJlS8nHq1CLkJxwtb7q7RqBpMmM4kwd3kBMj
         pxlJ2XCqCLig7iRXFze0Z3BslRXlVBXnvuLgAsOs4xa9OmS7gGT7XmQSmuf2mVCqyAb1
         T2g4yHyzhAd/c2h2mrx/aHFNDeEAUXmvBuoVHsaGtpzP+DiZTicNt0teAp4knUzP2qeI
         brww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693465; x=1797298265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=DfL8sHTmCN4LfvPl70kN2FNOOVPmZW1J5RcP2IOIQ1ChiU5Tm/1lj6SmoJICZQZgEE
         4a6erT2q0s0pdPUngNPnCgIFzQiccjVSsGqplIcSIFXD2+zxrGT9YGwcsIB0AoT0LL2A
         p14lRtZ/OMyBVZUNWjP5UL8mw4+TstIIQj/TWef0LoCApjevglkGcma5mT7OjK848SJb
         lYPqZG/UfhLM9n9Ym49IY4lrRef4APKpUjArdYiTrzfkP4R1ALRsWOIfRODbotwvamCW
         iEo8e0AeoKjprnFT/FsxoVy3xCZu8CZ3HFpO0YzFaX3JsmLHSkXrfsNY35cnQG5QUPnz
         o+VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693465; x=1797298265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=MZLiTXr4ucuxs1oZXBiqZCHZUzvqcKl7TzJg5YgnLoFjib6NLieQF0h01oxLbQVVw/
         5+7QJJFPmfNrWe6LHIa6YePxQenkAdW3ub8puoBL2ytz+GCLP0J/Gk2xay6DSjX7TKHr
         muBCOBS5V6BVydTnHLGL/b8u1tqTkntbHs/y3wOeqUle/DoVTzve6AyhppR4aP9T6I0y
         bBsfoCcUjqqXrX9gG/yFnZ+ex67umISg99hc7SKtUIcNDTZaGsGa+Fs6DapWpurMQGMG
         INCRvngyLQ/i+R45Vh1xcW+CyCN4NkkHmvIaX68js5XxVLwSqT4tq5SYWCLx2kIrNN6g
         +Wsg==
X-Forwarded-Encrypted: i=1; AL+hErF8op40MXQajgYKtgY4iLtIDiMM4ypNO8ULxsSlEFb5U4oXqJU45SfO+c1LV51v1e6ESby2gUpbWZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs8JZQ6VwfqSczZNJ5mnBf3gwjH/CV60/VIqxpVjGBYTUVJdO0
	m1zjdQLdc52W1H7rnnHjApWhfcuL2VYmvVT0/tCJFFYGvaQH14IqKhChp0rEbIOZkbttXmT/m+I
	Y6acj4hX+h/Jg3024BEiexQx+FT1pILw=
X-Gm-Gg: AZFdTZfnRAT2gwnnyms6z+mngUQofUGr4/QCyO/EcAx8RCGYB2eVih94PpfC6QrUq1N
	9/AMMGh0BTC23KnkcSzcjHYYDZp3k6SsR3QxX/SxyV3QLJ4j1yiJ/DaAJ0+qDA16H/1NZue0jmn
	/AYlmDOoM83yT0OssE8MfVCMU5jAilsQWVmwjTJUq3vep0DkU9bZNduFhYwbIF2UH3ch22C/0zl
	mkg11RTkyvuw2BTX3iR5L6HbbPLQTeUR9rfU8ki1G3Ep/jE3nR4tFj0RLNd3TjG99N0FIltXIlo
	+rBcvlOTaWuDMbHND3dJZbrI6eiTXFw8C0GcQ/7svFMviImu462H83oV/ejvqhnWvMYLxipNpdt
	0+kaneXj3Z//vdckjsbPbwX5gss/ifdkovsF3d47fQH03RNgxJhrdOoMkXw==
X-Received: by 2002:a05:6402:1f82:b0:6bc:a422:faa5 with SMTP id
 4fb4d7f45d1cf-6bcc125d87bmr7124168a12.42.1796693464457; Mon, 07 Dec 2026
 17:31:04 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <179640966005.164407.8143107641004101651.b4-ty@b4>
In-Reply-To: <179640966005.164407.8143107641004101651.b4-ty@b4>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 8 Dec 2026 09:30:50 +0800
X-Gm-Features: Aa3M54qw0zlXAHjfE6HNH9x6R5q5rEFO-Vy0vMwouQD2BNkC4pPLUBayAjgO8Js
Message-ID: <CAMpQs4+=KyA6ZW_hbWvYfYb9PZaeApZLQAPMZHuXEYMDZWKjAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/5] spi: loongson: SPI-IO driver for Loongson-2K0300
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yinbo Zhu <zhuyinbo@loongson.cn>, 
	Huacai Chen <chenhuacai@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-spi@vger.kernel.org, Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark:

On Mon, Dec 7, 2026 at 8:56=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, 30 Nov 2026 10:32:59 +0800, Binbin Zhou wrote:
> > spi: loongson: SPI-IO driver for Loongson-2K0300
> >
> > Hi all:
> >
> > This series adds a new SPI controller driver for the Loongson-2K0300
> > SPI-IO blocks (SPI2 / SPI3). On the Loongson-2K0300 these blocks reside
> > in the chip IO address space (0x1610,c000 =E2=80=93 0x1610,ffff) and on=
ly
> > support IO-space access; a separate QSPI controller handles the main
> > SPI pins on the same SoC, so this driver uses the dedicated
> > compatible "loongson,ls2k0300-spi-io".
> >
> > [...]
>
> Applied to
>
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.=
5
>
> Thanks!
>
> [1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
 compatible
>       https://git.kernel.org/broonie/spi/c/95d4f0e78e12
> [2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
-io compatible
>       https://git.kernel.org/broonie/spi/c/ee9f90f47cd2
> [3/5] spi: loongson: Add spi-io interrupt-driven driver
>       https://git.kernel.org/broonie/spi/c/5f826b02881d
> [4/5] spi: loongson: Add DMA support to SPI-IO driver
>       https://git.kernel.org/broonie/spi/c/0ec25ae95f09
> [5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
>       https://git.kernel.org/broonie/spi/c/5745abe3ffe0
>
> All being well this means that it will be integrated into the linux-next
> tree (usually sometime in the next 24 hours) and sent to Linus during
> the next merge window (or sooner if it is a bug fix), however if
> problems are discovered then the patch may be dropped or reverted.
>
> You may get further e-mails resulting from automated or manual testing
> and review of the tree, please engage with people reporting problems and
> send followup patches addressing any issues that are reported if needed.
>
> If any updates are required or you are submitting further changes they
> should be sent as incremental updates against current git, existing
> patches will not be replaced.

Thank you very much for your acceptance of the patchset.

However, this is my V2 from last week; I updated it to V3[1]
yesterday. I believe some of the changes in it are necessary, such as
directly using `ctrl->dma_tx`/`ctrl->dma_rx` and `xfer->tx_sg_mapped`
/
  `xfer->rx_sg_mapped`, and removing the duplicate definitions in `priv`.

Should I submit a new fixed patch based on this, or would you like to
review the V3 patchset again?

[1]: https://lore.kernel.org/all/cover.1796607746.git.zhoubinbin@loongson.c=
n/
>
> Please add any relevant lists and maintainers to the CCs when replying
> to this mail.
>
> Thanks,
> Mark
>

--=20
Thanks.
Binbin
