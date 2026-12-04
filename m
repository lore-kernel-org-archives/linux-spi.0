Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345883;
	b=qN07QCi3OExDVSi8eZkEzM70zsdy8W20ahsEjpkMdYl/zhuqji/dUrEDyfeZr8IEGr9T
	 kXGAOjHiiadfmZTaz/oul3dQSa27N9oZU5Lfj133Urk32Gi0RZvaDbgvvclwQHFYVgNUT
	 xN8qtlgetTkzRM+txRXZI4u2TrltoHzTrELs78eKn9rYm8TRT321H6mqtRNauAW+fGU05
	 fHJGy7V+5VDDuWpgPrjvbSLHdxfVG/KJVjVyKvedsBQpAV3cvwo8U9oDawAo1KDwsP7jk
	 ESuEMFfX3irXKP6ubZ00qUMUSNjiyobq6qvDEIX10756cBGlM7OwhRmB39PrRU4UW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345883;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=5r3CVAoI6LUbHoBGSS3qdqDmd7qD3V+Ontg/Sf1ReD8=;
	b=AId0aFJFJag4al7fUFlzTXMfXVIVf0Cw+P5n2tPt8fzkoHM/usUueC6tQdl2TRWK2Wh1
	 DaiMGf3CG/AcPfP4am6P9FAZzturigoLZL5Bwoxjcq1bKS0SLU3aOdvU1j0NeiAYpZ1Py
	 1hv7IuowH1AHAW3C94xRzXPQURI9ZXZ0R9t9qywDsFuFZcr17LrKi0Xe7RlSDzx07it0g
	 /A5jFdFUMKUiGdTOwF8CTxMOd9Vjw7XqqAD1Fna7AbOyJUrTvSPobEFAsIdl4WO8ih4pO
	 TlWubhHM6f83zVBJ1BJhc1LrQay4ICjZu5N3qUzB0p3agu8gjygyP597aT1/X66ZexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL02gLEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C18B606A322
	for <linux-spi@vger.kernel.org>; Fri,  4 Dec 2026 00:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL02gLEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320641F000C2;
	Fri,  4 Dec 2026 00:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345883;
	bh=5r3CVAoI6LUbHoBGSS3qdqDmd7qD3V+Ontg/Sf1ReD8=;
	h=Subject:From:Date:To;
	b=mL02gLEwL9B/Qouc3F6VnjAYNXmGWwkTBfOW8R2WAIOPoRP/wTxcJf7QDr6ukndQ0
	 76zYfgAidFWgQC5zPuHHsfVkZOYu+mMe6kQj2M5yf/1lzPARKi7l0oD3Nya084p60k
	 bYQkjCxv6la5gRPheB/fqs6awtjKOJPelV7TrxIvmwBVRfNO+Cov1cN1TPeTLA+T7j
	 MP5Fi8H4vAa43hDYw9ycHZBsknRuZinUSoWf8EjTwBMjKyurgPTxRKk5UpOXdE/M2+
	 ROZ00t/m8CYPkdXUH3o9Bg5ETEiZcLWBhKWqeswA6MQfdMJ9LhQ+Dmvn/fWmRjL52H
	 ABuNd/c1QgYpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F09C391B142;
	Fri,  4 Dec 2026 00:58:03 +0000 (UTC)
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
 <179634588158.741418.2767045019805055744.git-patchwork-housekeeping@kernel.org>
Date: Fri, 04 Dec 2026 00:58:01 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: spi-mux: error handling and delay fixes (2026-12-03T23:56:20)
  Superseding: [v2] spi: spi-mux: error handling and delay fixes (2026-11-03T22:53:03):
    [v2,1/5] spi: spi-mux: release mux when parent setup fails
    [v2,2/5] spi: spi-mux: re-apply settings after child calls spi_setup()
    [v2,3/5] spi: spi-mux: finalize message when forwarding fails
    [v2,4/5] spi: spi-mux: pass child CS and word delays to the parent
    [v2,5/5] spi: spi-mux: add KUnit tests for forwarding errors and settings

Checked 267 series in 3.02 seconds.
This project currently has 17346 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

