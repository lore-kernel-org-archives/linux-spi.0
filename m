Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693108;
	b=baEAQVwTHgX5RXqCpJE6srGEjBvWdRx8dVlFZpJBpqfJ0BC6NaglCQpMw4Gdy/wNvpnF
	 7vwf+zcrRcu6Rl/Y5nDXM96om7bJi4eS0JZDFtUhVIydAY6KpLGhT00v9jAikjhjKIRal
	 swbF1ZT+i8JoTJ73IbPyEtBniXR9RjIfP11yR+5rbaJILdtCHxi079cDiUt/PTvrB3NH4
	 v62664/2FVEQNLQ3SY+gzC/WM/AYa1nCX/NxMNdK7+laLRBBq3ZQc41HuFtXEHKs6f/Y8
	 1UjqPB4RwVntYOAzy3ixFa4v0QF8r5w11qHBgjPCcMOlVCHlMOkeEu1Wtf+pmWeKuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693108;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=Vf6BgtcDJiH/7e3XbXtWgH7TPkXt0MGpvSulcUZw9rI=;
	b=CQ1LlwZmq5sow4GYuRx0i66gAXAijHWq9RqDtfvXP6EnksTSqah+SOZ3Zdju7F3S0GhA
	 Dsi0/ITk5jVUt88lO99aDAbPEsq3VFkRpSGf1a0V52KOkbtk7AcwUmfQFmYx/E/OsD1sl
	 E2XyipCNx0lpCU9Nk4MlULwSFGwh/ZDJcvFmdSI6Sn/kUI3DRak8aCT9BJPd1b9vjUiTK
	 5DVcxFIvUJQHdFq+OLpRcyj6aLPpcA5K1ca91PYXzX2Sz6NjVMZ60MgESgEgVr/DpC0D6
	 58M40srZeiefeZtPUbc9KeM1N9pSrSWpE0lcEW5tcrH2BWQRbsxwR3fAFg8X5qPe3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCBq1L2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89335606A31F
	for <linux-spi@vger.kernel.org>; Thu, 31 Dec 2026 04:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCBq1L2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3C11F000DA;
	Thu, 31 Dec 2026 04:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693108;
	bh=Vf6BgtcDJiH/7e3XbXtWgH7TPkXt0MGpvSulcUZw9rI=;
	h=Subject:From:Date:To;
	b=WCBq1L2dDQxuRGGCn7KMYGpga6Wz3LDq1Igv6OnCdyqZHnyq8KABYNL9yLgOenOKo
	 xSP+Cut6MP8XFwmmLiGNxPjRwpk5y9mSDdsFoS0dKHQyzghycCm+77RpLqGnmVQT7i
	 U6A0g+VyYxF12ncgZnVGe2eu5XGKFt6CEXrPdNXbfxAvHqmDlIslKC66Qqc0UhQlAh
	 aEW/ilU6zjs5UEBypyRMeTPUajsWWqHlBuGQ8HF5FNMjk9xLa7guhoA7IRAruVIluT
	 qxgDKPqiIrPMh5yx4oNXIJVcjA/i2Fa1NVxabghyPQA/68u6WLBCGrB3UQL1VndSBv
	 m4J9hr5k38LyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 170FE380820F;
	Thu, 31 Dec 2026 04:58:28 +0000 (UTC)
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
 <179869310673.3838263.15152891684503163027.git-patchwork-housekeeping@kernel.org>
Date: Thu, 31 Dec 2026 04:58:26 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v13] spi: cadence-quadspi: add PHY tuning support (2026-12-31T04:23:28)
  Superseding: [v12] spi: cadence-quadspi: add PHY tuning support (2026-12-22T20:31:07):
    [v12,01/19] spi: dt-bindings: add spi-max-post-config-frequency-hz property
    [v12,02/19] spi: dt-bindings: add spi-phy-pattern-partition property
    [v12,03/19] spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz
    [v12,04/19] spi: spi-mem: teach spi_mem_adjust_op_freq() about post-config ops
    [v12,05/19] spi: spi-mem: add execute_tuning callback and spi_mem_execute_tuning()
    [v12,06/19] spi: cadence-quadspi: reprogram CS timing on every chip-select switch
    [v12,07/19] spi: cadence-quadspi: move cqspi_readdata_capture earlier
    [v12,08/19] spi: cadence-quadspi: add DQS support to read data capture
    [v12,09/19] spi: cadence-quadspi: add PHY tuning support
    [v12,10/19] spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)
    [v12,11/19] spi: cadence-quadspi: refactor direct read path for PHY support
    [v12,12/19] spi: cadence-quadspi: enable PHY for direct reads
    [v12,13/19] spi: cadence-quadspi: enable PHY for indirect writes
    [v12,14/19] spi: cadence-quadspi: reprogram PHY DLL on runtime resume
    [v12,15/19] mtd: spinand: extract variant ranking logic into spinand_op_find_best_variant()
    [v12,16/19] mtd: spinand: negotiate optimal controller operating point before dirmap creation
    [v12,17/19] mtd: spi-nor: extract read op template construction into helper
    [v12,18/19] mtd: spi-nor: run controller optimization before dirmap creation
    [v12,19/19] mtd: spi-nor: reset max_read_op frequency for security register reads

Checked 260 series in 4.31 seconds.
This project currently has 17500 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

