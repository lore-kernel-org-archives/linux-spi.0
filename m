Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007481;
	b=hEVRIjMqYsqb441DpcMIgx0eS/dfbJR9EFvCMAWG+YpH4+iiEFYrwSfcb8oM6gL32o/O
	 Gsw+vUurbdbhVi9ISzJsE/twHqeRh5pHfOLDiU+QjSiWkPHClKghYxrWE0uwlsbaVNQ0q
	 FR2yzLhrAc+vqprzVT5XcCJgEciDcJuvPBtMfk3fLIbiLqEV0KwjFkkvx461NnlqaVbqH
	 LHjHDvXGOdG7U7WNaCqDbxhAfnG3LX/j32aogVPsXkbqC335i2JZ3R1qp3raeUfJBQ8It
	 NBzd7m9jiDs5bK2Fs78B8MTWB5NcCsh73bCfenwntktCTGcxiAuj45FSa637ewBDy5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007481;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=37ubatyx0KLGwt+KifUzUAsFeBTE47aeY5YBRZC/Ypw=;
	b=dgFJEbQgFqtIqYge73drjw0/HIUigu1XuzFNvqou9wG+LB72EuE2nlQaW6dumXSDu8JR
	 NPR/hk9f0gNCv4IR6HujRXgvycrtBTwgX8XnPlzSB+t2UaDVsOG7udTBMB0fuynoBW/eb
	 jE963mSnf94t7EGfdVFoJHBB8hQ/6ZEz5ggbha0i6JnAnZJfQ1iy3EcVQt6aI5+5y3LZV
	 +nlmTN8GUnfyIspAP89HQlxV7SlC/unFYvx0TEaiKyA9EM6xzf/vnSq6gf0OQsCeVqAoL
	 5Deb9xYgiPIIulC7qc0c2/y0UkMgujEK1nrhT5fkmc0ZLngPuGJuFfU0p8tyjr40g2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESlg7K6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7EF606A31C
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 02:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESlg7K6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9241F00897;
	Mon, 30 Nov 2026 02:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007481;
	bh=37ubatyx0KLGwt+KifUzUAsFeBTE47aeY5YBRZC/Ypw=;
	h=Subject:From:Date:To;
	b=ESlg7K6LJtcVuKJAT52FiuulDHuhR3gt2MNrLVIW7MYfhY/68JoXgWzwkaMCUTCJX
	 ipAzMTSHtP1id6xvkzgS5qsyuGUcJDb1sIySiKUmyi6UCSqn2HiQUf2xzzYAlE080f
	 uhocsC9vLpE1nvucivEaubgSK3aFDuY17R67/bPFXvHyXA/2Uzor/DfgW5rHXILgyK
	 ggtnJrbEAMAa24NulzsAOEu7ogsiuu9vbanUI/MBqtmljvh9nr333TjCIZ26L5pu/o
	 PCvBFSPC2mrJkj1QPwKbAD0Mj7Yu1mv3RwGIzXjw8V49ScWz0SI9JP/riW1EkRBuqs
	 BpQ0/7oW1A7nw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71879392EA78;
	Mon, 30 Nov 2026 02:58:01 +0000 (UTC)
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
 <179600748012.3015336.10796738159466141291.git-patchwork-housekeeping@kernel.org>
Date: Mon, 30 Nov 2026 02:58:00 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-11-30T02:39:34)
  Superseding: [v1] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-11-19T10:05:07):
    [1/6] dt-bindings: spi: Add Synopsys DWC SSI v2.02a binding
    [2/6] spi: dw-g2: Add Synopsys DWC SSI v2.02a driver
    [3/6] spi: dw-g2: Add indirect read and write
    [4/6] spi: dw-g2: Add SPI-NAND support
    [5/6] dt-bindings: spi: Document DWC SSI XIP properties
    [6/6] spi: dw-g2: Add XIP support

Latest series: [v2] spi: loongson: SPI-IO driver for Loongson-2K0300 (2026-11-30T02:33:00)
  Superseding: [v1] spi: loongson: SPI-IO driver for Loongson-2K0300 (2026-11-23T09:44:46):
    [1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
    [2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io compatible
    [3/5] spi: loongson-io: Add SPI-IO interrupt-driven driver
    [4/5] spi: loongson-io: Add DMA support to SPI-IO driver
    [5/5] MAINTAINERS: Add myself as Loongson SPI maintainer

Checked 255 series in 3.59 seconds.
This project currently has 17306 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

