Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861269;
	b=OT0QQfE18NuiAnFVaxnZbQOHFVZZCkZNY1A4PhaVgKwtdjN3nPRI2S2KjlaHd6JvFdIj
	 f/UicTnEfAFFUZgQEEYAYEAtF8YnFsh8lZzcHOM4sjDOs7sMyVcjnarxbp2mMpNoLOQSs
	 DBFLgUxMSSGbj8m8mwEKPs0ggBXxUxi2FCD6q6afmBOR2CV3wicF9rjejl++tfRZ2BHKj
	 /Lnned2iW5kgoQ06/pN2ytWN0nuMXjfNGLB0w7rSyxnTAt0pLGgp+Do7tR+FM43lmWY5O
	 qUlQyH0EK5HOfHJJZsCayxituYKK/eoxVwehOOPXIPp3okbU2O2dyjhO8pVQe+bTfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861269;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C8I1gF38RMFTY8EiV2KDYjHTmSR8miKi4vxjVYSL/gA=;
	b=zosQMK8aFhwHyj4Xu7p3j0+oPdcdSIIydXzuE1LrSIzLFc0lp7Q8i60/kbClyQyDRCGH
	 hHs/o+nFxGrzTTbkABEVReuffEonFMCSevcwzNMbh9VWIH3/DER+dMjnJafiD8uwkXSSh
	 ClhFf/TwL1EGfjHcKGp3Z7LggrDWS5o1R/a8wSnj5yuQL4Rlvr5CYDkuCY1CY/17M7dhb
	 nZx0MF3rZudCx0zv2BM8T0FgstrOyOT9kAfVzRFJhHdG4PrQs315QjI5NpEjSFt8L1915
	 wS+etD0j2kzeTinzkVUxLngSeVIVEFJfesNr689aGmSejnq4AE9Rbi6sJUwpI9fBdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXjFxBtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56090606A31A;
	Thu, 10 Dec 2026 00:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXjFxBtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C1A1F0092B;
	Thu, 10 Dec 2026 00:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861269;
	bh=C8I1gF38RMFTY8EiV2KDYjHTmSR8miKi4vxjVYSL/gA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OXjFxBtUvaRX3i9iMOAavZgYAslD1xORkPCeiF5xqC8UIKMqcCv2vcgcYyLNLTVxX
	 vi2LFro7DExIWPaOoEluY65T/ILPrIRXd7NGnrTV67gfUtAaWI1vmL0Q/CTuMfSMT5
	 rBEIbE51FwnxdldmSLecN6K6CG2eS5yWyMBqiO4QskM7wQf0hmzIrL90ppbQgw9k89
	 96olxBVSCU9SinWtY4sGJJdh04hk9C9TmWTb1DRT2zWOvdzMkKoZjUiYq7uMURhXZ5
	 oAhW70xwA4JnbZQ3cpgSjj/dEbyF3ZPfTIq5iTtzB5Q7LqZJyTG+3LIlutVm5bEpgI
	 UZmDSr7w4eIrQ==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128151643.16934-1-sinha.aryan03@gmail.com>
References: <20261128151643.16934-1-sinha.aryan03@gmail.com>
Subject: Re: [PATCH v2] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
Message-Id: <179685756049.65207.12777824727867572737.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:06:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pYKcpYEae4H1UVJJHC3B/2UhNg/OnNweBykmiQVjPWY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl3wY+VRQwelNcHjJxtszOTr5tHKbsj65Os/RnvOZ8P
 oTn4qzVHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIOm5Ghv+SC7nmLz1+Lm1n
 8ZeaudNtVDY8XX1+C99vpgnHWf/8/ljI8D/Va+qKyPtHLYzlvZ4ph7H7V4j8V33iI/7t3487mYF
 7J/EAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 20:46:41 +0530, Aryan Sinha wrote:
> spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
      https://git.kernel.org/broonie/spi/c/ba3188296138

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

