Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011905;
	b=AnN9O4uEhoCZs7KGhEGtx/JRIIzi3u930AQMWvcPUIsbt/Nqhl19EYbOe1XuSssPYYtk
	 vAyx6VELur5nvT0rAQ2iquDXMfJP8xvVasMxINDP4q3kp3UWFehNZUeUc9wJIPacKuhlE
	 8T41so2y1+LY64QaRaTscXUnkvX1fjqGZRXQ1uafzPUuY7/VKqDtgMkIQbQJhJJPCJRHZ
	 e5KGrsRiTMs3Fn0482xVFVpFl+aWGbj6SHbG3Obmho4XKDgOP7ym9/n4rdSYf5gosTZFq
	 5ij3KF4PGPhKC36SFzbSaBkTNRyQHhDTVDIXfVERliSO2ZoYcL+YhfdS53zEso/cIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011905;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=VOHYqANPj6PVHjWnosByOI7NqfsySfbAh3vYXKreWtU=;
	b=gMsUlIhj9iwEtyGacSRCy7CDN59SfWQsk3mKkxxOlpZvJFmHjS7HGmNVzKw1LLyxbgau
	 yoK7qo+m2F+DrbpnqqN+DOubh8G4VXIG2IsFV32hBaJ+wzotXM1SuterAS5yDDCB95nsq
	 CMQLorZwl/LXPBk4PmUMB6OHLTMD8riYQmFAJMPOKdqZ1FDRiXLfspqcpqidy+nN6MjY2
	 UAVOgEPcDMowXQudOjUB0YgMd07ID6ZmskupzfKwg02+2GMEEIcXPHSA/pxJd1XoXlE/T
	 cUk6q11oze+RT6UarZBYW7XvFS2f9nYvQ6FpuYlVvLqvW5Hyrw0FLq49JoCnPxANVqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHa1ko9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD60606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHa1ko9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297A81F01563;
	Fri, 11 Dec 2026 17:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011905;
	bh=VOHYqANPj6PVHjWnosByOI7NqfsySfbAh3vYXKreWtU=;
	h=Subject:From:Date:To;
	b=kHa1ko9gAUO/KELUwvoQxtXRA7DbnbynqwDL1DvciHi9xnp1tU4digX0FeoXAvmWn
	 0lr2PFa6ZNSAGpcv1tPkKBsbmCIKYz+mEQ5NBadX7aUU+0pxcjh6qtTUch56BN0Zmf
	 ubei+9aiGs3pe2wR1ENNyd1ud1es8CW+GcN+spXWL099S8KyWURh/byxFXex8A538S
	 F12rW2vdqAGvJwhaLTvOkiTEN0nbrLcrvY5Dt63N/KISQcJFdX/KFcs9ErRKAJOUQm
	 re5vvB0bcyQBGkTNSGAlchhijflYrquYSzZnJq+uO4hqyafnwtAMzwmyVDx1RoKX8T
	 xZojwk+oOjegA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB13391B072;
	Fri, 11 Dec 2026 17:58:25 +0000 (UTC)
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
 <179701190368.853409.15715898707805824329.git-patchwork-housekeeping@kernel.org>
Date: Fri, 11 Dec 2026 17:58:23 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v4] soc: qcom: geni: Derive SE clock configuration from OPP table on SA8255P (2026-12-11T17:44:28)
  Superseding: [v3] soc: qcom: geni: Derive SE clock configuration from OPP table on SA8255P (2026-10-15T12:58:20):
    [v3,1/8] soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
    [v3,2/8] soc: qcom: geni-se: Add helper to set SE clock rate via OPP
    [v3,3/8] soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
    [v3,4/8] serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
    [v3,5/8] spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
    [v3,6/8] i2c: qcom-geni: Vote for SE clock rate using OPP
    [v3,7/8] i2c: qcom-geni: Use common GENI resource initialization helper
    [v3,8/8] i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

Checked 269 series in 3.42 seconds.
This project currently has 17395 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

