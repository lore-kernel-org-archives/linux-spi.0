Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939406;
	b=y31J57aLQ3SKZfev1iuVnvttAkCMmP/9mNR7P2eIPGenKYZdw8br11VNyLVMBur85/nK
	 6xsQsn2tpO316NG6RT0lzE33vB/u4L8+s17AEftdeSgLTSAJXZ//CCgsTVeM7KnbZg90M
	 EsvRK7YNynOFTVcb9T0OX0of1iS28Rk/crTcF0Wl1kNN6M5ShvqxaU8oMzZzs4Uh+gl9a
	 CMGJbqsuKcp9Pjrd0Zcrbrf+t+Ppil2WhmVCaaRdMmjt6TDEVzlgbIEfRQtXkfGbZkYQV
	 dnJWbAYx9xLo3zgs9dOBTS3FlYQd7Y+GVw3UhOhNPJjSkggRzoxs850EnBWfd4DmBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=xUIv+xf9OSRhtKNY0zJsE7lQAAn1X1zXC4kflBuXh7A=;
	b=BtCqC3XS9LUh7Zaa16As1IboNpIigriLVCzvZIqHNJnis2Wro6Mxz4mEQwOASya8Q1rM
	 g67oXxq/yDsst14kciq+i06442XRC8d3sovel5lzEqTRDHr5HDDNoN96EPKv7W7NdcdPA
	 AxG4e4wXYbT9Rv9pXO0O0lmhN0dbmb2cE5Av0TV1ZxpsmtwOx06qk6SenIF4/QkWBYBt6
	 f6CaVyFVvA9UwhMRg09fxAiy/eEVyMgNYT6hwFxlAjeTMrpH5H8cT7ZdV8BGzvosN6PHa
	 BgReCyTYAlFfIKDgTVDCxpHvul6R0s5ZbdPIskzT22nRyft7o2i/JLa5uF96Xi19Z4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRK4pVFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BC9606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 21:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRK4pVFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C901F00A04;
	Thu, 10 Dec 2026 21:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939406;
	bh=xUIv+xf9OSRhtKNY0zJsE7lQAAn1X1zXC4kflBuXh7A=;
	h=Subject:From:Date:To;
	b=IRK4pVFH5DMMe65/FLafs/2Lo6vHcTJEgDvEXr8NXxHuXAdDBbrXBDWPMU5pqU4cy
	 bVdbI1ztoPhOoMtIBAoldUgKDRzAylC0Gkfu0gkOR06kT+yGqSeTx2820tpS/VhjJw
	 B27U6+0dl/QHQZ/OMS2O71pi3C28ZwYvE9qkmmjtlhyI+O3Fp2vM5pASSXPJzvK1Jv
	 xekobeooPM2/ZBbSfyvL51w20+thSyfIieANI1b29jTCx29/Oml8f2v8pw50cxZkjT
	 5OIhU4pnsFmuBTD9h9r8vB7cWPQ/j8QtWlOqXj3oWA9jrqK1JY1JpfoAcBpiXFfYnQ
	 ncWLwqbLnSlHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F1863805CE5;
	Thu, 10 Dec 2026 21:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179693940479.3902118.17551574952899215661.git-patchwork-summary@kernel.org>
Date: Thu, 10 Dec 2026 21:50:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: [v2] spi: MAINTAINERS: Drop redundant spi list from drivers
  Submitter: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237892/
  Lore link: https://lore.kernel.org/r/20261210071402.21414-2-krzysztof.kozlowski@oss.qualcomm.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


