Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061408;
	b=A6UzFLo9TDer+NZseWbfyqFCI1svGv+DvpCsdz0JySEaZ8rY9FSv9IvMPEmuhglphPgA
	 sOIdivlqkdjDuOQPpiivbof5bwen9B3FOZNNFFhKqfdbOCWu/rLtPRTuQhPg5DVypq1iU
	 P0OmIvFvoIiS8qHDiRMXj2FKgLRNEEN3iIAFfjwh03UP5NAy8bunsUQIpbPG5+Yun/QTA
	 yFV+RM+pXJ3vXAdbamfCdNVllqjD+4xw2I+ZWyYrOxL7U5E3AfoDZ5OxSESjXrROCSxif
	 fN/TR3OlFoaVGMUeaQVwMwfFcCkUF23Ghnk4w9X+MW/O+qc5ekVeCenD5o+7Aw6mb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=7+dfpaY/NY/pk2uwAmqER0T93I6SmF2EPrj10L3NLjI=;
	b=FaDr5GTuX8yrbE/8f7RXf5nUrfm+Yucso6S13/giLFs7HExu9wND7cW0sbvR15wrmIsR
	 2bJEwS0uecAZHPP/wQe8OXjzIDkIDbNhCm8Pa08LFlKsfWS/0LRaDDRtjDLMNNToGTiXZ
	 R8A2ex1PC8eYaWTC/hLIDfCVSQ3qanykFd6NUM28tfCP0vU2LSsi+bOeTGLiny4lySamE
	 TSAejHHLuH4hS4FY6IQ2tjWWiHxGNYsxeFGaijjTkEPVz4AULeF6U7NS5JJw85Se3Hv3L
	 PrCC7xUKHZ/cMPBtN3egjUTP3CYAsll8aXMl6uVWVqYwjW0/GE+zDl0Lt2uOiKMk5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr2eAP1g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C52606A31A
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 21:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr2eAP1g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2481F000D9;
	Wed, 23 Dec 2026 21:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061407;
	bh=7+dfpaY/NY/pk2uwAmqER0T93I6SmF2EPrj10L3NLjI=;
	h=Subject:From:Date:To;
	b=Jr2eAP1gImfQGFk2avL6o5rlbaBCpW3VNOg/3QPMin7oPvJU4ohCN82yjeGpk5b3Q
	 PKwNqfL+GQM3DSgIKedO2XXp5mugpZ1i0z2GyuP4BSewrcljWEldIyjmxk68mz+pWo
	 8W/E0ribhvMZFXW34h9uxsLEHgnN6AZmvoukXNY69d+kqi94eHojEQEFRv6z+JrilN
	 KMAdW0oDtJbj1/EJE4ZTLZoyae83n3j4PIxngaJdS0MF09doG+2CkUpqkenOCG56iy
	 jclClkgIN8C4+9bDpyoB9lJcyx6evWyVAC/KqXlAKwgb8E1qaMnk4gn+349M0gR7O0
	 pHTVOOKc5lPlg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 724483808236;
	Wed, 23 Dec 2026 21:30:07 +0000 (UTC)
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
 <179806140586.1989220.15439033571320193044.git-patchwork-summary@kernel.org>
Date: Wed, 23 Dec 2026 21:30:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: spi-mem: reject operations once the controller is suspended
  Submitter: Kevin Hilman (TI) <khilman@baylibre.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1247115/
  Lore link: https://lore.kernel.org/r/20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com

Series: spi: ma35d1-qspi: Fix continuous reads
  Submitter: Miquel Raynal <miquel.raynal@bootlin.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1246947/
  Lore link: https://lore.kernel.org/r/20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com
    Patches: [v3,1/3] spi: ma35d1-qspi: Drop a pure software limitation
             [v3,2/3] spi: ma35d1-qspi: Reschedule during long PIO transfers
             [v3,3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer


Total patches: 4

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


