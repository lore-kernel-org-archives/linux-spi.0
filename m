Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178346;
	b=BAyr8HJKYOPFSpLJi1f828vWmxUFu9/wtwRoLzx1D8ilI4RhCQVJltGFuSEFl7wuGHog
	 F9b+kTSDtTMf83NA5hnpaYscdSjGU57BZxZ+rxOzcK/omPN31/0Vant5T/ObgJxZLBjKB
	 +BKVjlsunG9YtnPsrOfj8S4fRI7Uz/BAB4OynxeuS54aTEU4fXHBVg1Py/fKuCVPjPrIh
	 Bt7C3fgb/WJAv4uj2IKN/x62R2I3DOpZ6hQ4zIJTlGMNHu8j2vcfuOQ9us/QvHJOBrCRX
	 J4hEEV8z59nZD5iP0nnXPJnmt9OiRuUUzUU3pRYsX6hf5dkUtd0p1q0gvcb4Fm9QB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178346;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=L2hgn63VNQnRMdjaxupZzRjM1YXuKY9CsafTZMrQa9I=;
	b=qbIw8ea+BVOC597iEtCdG6GcbdAqwc8KmNivb7oc4t+L9laAUF1BV17OnjDnSgIe0bJ7
	 QNzk4cB/kYVtJVfPsRkU4NHsDQgCPdgkueoeziQe3hwsE6fu1E5x/CEYyzvLyYJBs16By
	 5IscWIc4/clQ4FuBl1hCTXt4PPrtC3mGasiDAxPl6Rm9YsF341xPrWLfg4eM0qSRLfQ7u
	 Q0Wc5aKLKJm+yla+FWoOjhpApkRs/QB8JX6ggmQuvUSLZPxw5hCFkAFbcCmhNG/q84rnS
	 pPbYjmEGj0jY7zf8cQ4uipczsv2cptaMjVAlbAYSoSmYw/tq+L/Jy+Ho7XMnex4Jn7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNbpHCoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857B9606A31A
	for <linux-spi@vger.kernel.org>; Fri, 25 Dec 2026 05:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNbpHCoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8851F000D9;
	Fri, 25 Dec 2026 05:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798178346;
	bh=L2hgn63VNQnRMdjaxupZzRjM1YXuKY9CsafTZMrQa9I=;
	h=Subject:From:Date:To;
	b=CNbpHCoF/cKqRGSoBhw/t3ifSwXDz9apq9Vzw76AZFU1Z6UNSNX/cakor1q/qLtH0
	 C0rzJqTXfMM3pb0xpp78s29bmvv7QclDUukVP7e0IXR0MqSR4+nsRqs9KzXXZdB+pR
	 3hMeoIEyNPfOFfGzNE3gQl6qx+Q2GaEJfqeIlfdB1fSoYrAlfOX5VrHs1CEZD1+Apy
	 zDJUCL2urnSWUsU61WEUgmSKvFa/Z86mqoadUD0IL4U6JuqZnC5SozFtVxq9n01JCE
	 S/4P8IWKpJ5mZ/WE1vK6+7SW1qGrAT5Q5z3Srjfad40Chw2oZeBwOU4w2/W47KG70D
	 3w9g67FytIxsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 01D9B391AFC4;
	Fri, 25 Dec 2026 05:59:06 +0000 (UTC)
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
 <179817834464.316722.3737380068505640969.git-patchwork-housekeeping@kernel.org>
Date: Fri, 25 Dec 2026 05:59:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v5] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-12-25T04:59:14)
  Superseding: [v4] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-12-18T07:10:43):
    [v4,1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
    [v4,2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
    [v4,3/5] spi: dw-g2: Add support for indirect read and write for spi-mem transfers
    [v4,4/5] spi: dw-g2: Add support for SPI-NAND devices
    [v4,5/5] spi: dw-g2: Add support for memory-mapped XIP

Checked 276 series in 3.90 seconds.
This project currently has 17499 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

