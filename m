Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839118;
	b=tWrTHOhdS3UAE5PCuqqi6P8VRepTSQe1R3QMWa+AD6z90e9W1lK4GtQ1TbpqLV+HD8Lw
	 anIt4ikd1Py6uwf8Hn4ONl3Xh/IlU64AUOLVL5/ROrEAQdizWGos/giXBwe68e5gAr+QG
	 HpuBfcjlOHt3VJoyrQ3+VFC4sPM6w9knnztTCa39eqm925G7LPi9nBaQQbFiSnrldNgZ/
	 27IVLjxu+zSUPSIGcJlNS9O2zQq9Oqk9OnPVdjk+4QQ91mbYF9QICiZ/KBWBsYb7WxfNS
	 xWQr9BIZmahHOeII9vPLfMSDJZvggBARAbR63+M+zBUYxeSQ/TXKjnV5nwC8wdMgGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839118;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=Fs6B14fOrsTYRI8H/buWuDgYH1bIuoSo8iQv4X4QZzM=;
	b=FahHW2dOwnsXdHUbuM84FHyZLUu1+GiN+PAwbc1WOrlMjID6jb+2iwHBP0dPg8mLno0F
	 LTT6tN4NCMSdQgG5DxCAZ5DCe6SwKGKiK0tHZDg2D0mcLXX8zwyFDAaav8GXVuOkCy7Ic
	 kqqY9xxvzHnVXnBInKzPTm3U/v10gWc2f+8nfGsEOVDTDWcQ+Jti/KUi24edCRR5HMKl3
	 hKUcBddmx8RQja96Je5UJdH0pMzWg6BsIAsfs/eIR/KFjoFEUiEz2lJAfQB/yWbvUThgk
	 4OcDw+K4mCxIMCY7VZPDbdUt8oPlklQ1yH/u36ot8IGdedCEEshDBVwrhqqIWzZV26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0hqGw9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147C8606A31A
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0hqGw9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC651F00A04;
	Wed,  9 Dec 2026 17:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839117;
	bh=Fs6B14fOrsTYRI8H/buWuDgYH1bIuoSo8iQv4X4QZzM=;
	h=Subject:From:Date:To;
	b=M0hqGw9Zf98X8LTDaCTUHoHxd+h7dHWZNIpXE+e3tP4OINsg3SnfyrPF4suXeAqjf
	 qggGSmgnjLgR5lpf0FsuntdwBAvHBzRtwPHZQKJBhzZX7s8PVecdbrqaBGu4beOQ5T
	 nd+Wq2qUeHZy9/CVCYvE/Sdh3pHqID4PxFHLTh37uD/v0azDGSdpJ0Mh70lE+Iw+Cn
	 h+fyPbSy0vsjrEocmYRuefVmDKxiTysbDxZ3BIxCiBCM2fr9I9snVsqM1rsM0vUfMX
	 RbWWrPgojzOkBHYcoUtFx1jsyRfLW71nev9bp3kacuSusKHJSZjRrAFigI7eQ1Dk0c
	 JJgkBB2fPBi/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 994DF3809A86;
	Wed,  9 Dec 2026 17:58:37 +0000 (UTC)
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
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179683911627.2531744.11581572221132703951.git-patchwork-housekeeping@kernel.org>
Date: Wed, 09 Dec 2026 17:58:36 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v7] spi: cadence-xspi: Add support for panic mem writes (2026-12-09T17:24:20)
  Superseding: [v6] spi: cadence-xspi: Add support for panic mem writes (2026-12-03T09:11:08):
    [v6,1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
    [v6,2/4] spi: cadence-xspi: Add irq-less support
    [v6,3/4] spi: cadence-xspi: Add support for panic writes
    [v6,4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line optional

Checked 267 series in 3.31 seconds.
This project currently has 17369 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

