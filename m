Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642853;
	b=Md6jfIgznixYK7HiCIC58pADijOSQm1+Q0sJ3o2bK3JHLch8sd9F8+swyEbedYbvckG+
	 Zfa1XAMRIYRAWxpLEX4e19ABquR/JDJ2fLFKHfvMI1NpuOIVDZR6KOLwfx2RcRok5qIrK
	 oY0q/fn1TJoS6HNKB4iOX/9z9KyLzDemYPcXuJm+2C1vZKOpLtfhbQlsjzWktfFlr+zJ2
	 CFz6tPPvN/Y2N6m5Nw3kcyashnJpFnMEpkHT5o/K4EBMvK//O96IFtcJTH5w8et3bfPl/
	 mheJx7OTx7dMbQ89trD0hjR+ckR8V4GDxhtNcrL6ZCI3oceQ5zwsceFaaH8yEZ0nCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642853;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Ujm54Q5YSckW3dXFt0wmmMREOLyzplr+oFs/cel0r14=;
	b=GT5qP3VZbE4Ekmd9TZTOQvWdTGEmEgytjcjTV3FCJAO6m2hUJ5sk+ah5g/7rHzBL+gX7
	 flANhDulOZTbzsqN2a/1fA2d184HvMJi9bDEIQqXaTFiJ8WDKvl9fhwPVJK4C8eQsEuFj
	 P+pzLaLIOm5j+gMg4RHAx5HKzf16RYfS8PqMtq2tEx7e2AV1jAVR5gi8DPJWn1ADMWUdK
	 0qM9wL1IQTeRwvDvbN5UE/MIFatox9mr4JmPyhivvzy9uNjjZv1d8JGhK44yjRmnSnbIS
	 jCDSp1zw8D5WCvneMlMH9MNnEQ7TaEo4zjEyVKDD2yi16eaYfj1/Ty4GF/QS90JqHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uyqprvi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09EA606A31D;
	Mon,  7 Dec 2026 11:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uyqprvi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CC81F00936;
	Mon,  7 Dec 2026 11:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642853;
	bh=Ujm54Q5YSckW3dXFt0wmmMREOLyzplr+oFs/cel0r14=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Uyqprvi6dZNRRhII9rP7KtHGbVYrvISPxSUAqj37fNv7/c5K0ZbCs5OoSToHjy+Pp
	 yPgUzZbvh+lapPsGHM/r6k8rjtgk7sVqC4xbRU6GcSrSK8VYuq8r/Qwdd6WBXxgCr1
	 FQZzQhslJDFBS7mw+lW3zPNoIw4eA+8mPju8Kn1h4kMTdFR2bPMHAKSh3uEVlESep2
	 VxG1prepqrlTuthywYd40HGAzesNT/LNO+VSc5LTJPUeR/fWtVG99nhHV3PUgtMiNo
	 KAUeK7Hv/NbV1UUWc2pfwRNU2/8viW3v9nQgW1wJ0goRAJm0yTUQC6HtrG024YpLt9
	 2xt85oOTEQlRA==
From: Mark Brown <broonie@kernel.org>
To: Raju Rangoju <Raju.Rangoju@amd.com>, 
 Krishnamoorthi M <krishnamoorthi.m@amd.com>, CL Wang <cl634@andestech.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Yang Shen <shenyang39@huawei.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Alvin Zhou <alvinzhou@mxic.com.tw>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-riscv@lists.infradead.org
In-Reply-To: <20261126-macronix-upstreaming-spi-driver-fixes-v1-0-ca8e924cca1b@bootlin.com>
References: <20261126-macronix-upstreaming-spi-driver-fixes-v1-0-ca8e924cca1b@bootlin.com>
Subject: Re: [PATCH 00/12] spi: Misc fixes around the dummy buswidth
 handling
Message-Id: <179639584600.164407.7172610689104842871.b4-ty@b4>
Date: Fri, 04 Dec 2026 14:50:46 +0000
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

On Thu, 26 Nov 2026 20:10:19 +0100, Miquel Raynal wrote:
> spi: Misc fixes around the dummy buswidth handling
> 
> While working on the dummy.nbytes -> dummy.ncycles conversion and
> especially the conversion of the spi controller drivers, I realized
> there were many misuses of the buswidth (plus some misc enhancements).
> 
> This series is sometimes limiting the dummy buswidth to be the same as
> the data buswidth, which means I am now flagging controllers (or at
> least drivers) which I believe do not support 1-1-2, 1-1-4 or 1-1-8
> transfers. This is required to avoid issues on the number of dummy
> cycles on controllers handling the dummy phase as an amount of data
> ("bytes"). For the controllers managing cycles we now have a much
> cleaner alternative, which will be implemented in a following series.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[01/12] spi: amd: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/c14fc746cd35
[02/12] spi: amlogic-spifc-a1: Fix a typo in a macro
        https://git.kernel.org/broonie/spi/c/ccccf4135a30
[03/12] spi: atcspi200: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/dc6920076ce4
[04/12] spi: ath79: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/b9ba494333da
[05/12] spi: atmel-quadspi: Drop redundant address buswidth check
        https://git.kernel.org/broonie/spi/c/fe053e61237e
[06/12] spi: atmel-quadspi: Reject SDR address with DDR data
        https://git.kernel.org/broonie/spi/c/532ea486477d
[07/12] spi: atmel-quadspi: Advertise DTR for the octal controller
        https://git.kernel.org/broonie/spi/c/cf56e1a3679e
[08/12] spi: hisi-sfc-v3xx: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/3569919c1d0c
[09/12] spi: mtk-nor: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/9f67233396a6
[10/12] spi: sg2044-nor: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/8e06e3bbf77a
[11/12] spi: ti-qspi: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/eb14685d53bb
[12/12] spi: zynq-qspi: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/f96e0680783c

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

