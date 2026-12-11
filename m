Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990300;
	b=0mjEApBfBZTDToUb2CBD/nU7dg6dui/KsX9HQu7ZH+rrC6R0+gVk1iqOyl4O1zOX6f0R
	 EPNju0RQN0f3uL/qJG+gFaWnyXynR+6TFS/lN8SmL/WICrINz9HEq3waOCFneuDfTBWgo
	 j1ouED5Rkw0XLsSG+wbxOhUtrJY220HL7KowxMC59AsW66rq0JtVHNneob1lDe1BonpLf
	 I5H134EOP+/MF1thkQm3GgY6R/E2mgMcLoUQb7tUCIqoWJJk0ZJp9k3LkGcE7Ryn3wAKx
	 YumzQ+DAvB2oAD8FqtZaxiE6dM4zCN5IM3BF56XZ8D8qfaSd3oGCU/Xtt9d8sleHJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990300;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=1qTM0/Dj81EDdoqt2lHjK3IQgqmL3q4YORdW8Z0oWKw=;
	b=opTqH9ts6i6KDWLaMUSrLyXUpMNt2moLsZ/RSVu390ps/vtVyrnCDbnssUJgPnGIvXLw
	 C1lLPZdkZ/xJwsp3heqQjIhH8vkjZqoffQ9jyRCDmtirO+6L2+vjyi6ip1U8LatdMYnC1
	 N5aXxo12G90kt/xaFx2IWyT8WMd3H7nOk1VmCzuOW4DF8Nrwn6I2GFY7ykV1anVbE8vKY
	 hMu9UqoI75fgmzN272IqpcSyjfVHs+vO/w0zle2cm1zmgOBf2gE+C8GAtwWEW+AO+mrzK
	 sxmtpRhuIYZt+VaSERXg1buwM8vlav9Ki97zLik03Y91Z98uEAoLx3AU1b2lVPPP64Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icl0P1gz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACAB606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 11:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icl0P1gz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730D01F0092B;
	Fri, 11 Dec 2026 11:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990299;
	bh=1qTM0/Dj81EDdoqt2lHjK3IQgqmL3q4YORdW8Z0oWKw=;
	h=Subject:From:Date:To;
	b=icl0P1gzJHDc8IuOeOEMRCJ1RuFioOXI3beYN2EUxat1ddFIRRsqW4pgoFrkFWvpH
	 2V9ODfAh6z3S/sTC7DhKzzG1xsfoMPp+y4ay6sZVQSBxXG23w4YC5Pf4zTzyu258N+
	 O+4mmigdTZasm0GRF/t9pD+pLEQKV7JiW5eLid+nk6TiCfmxvSPzC/3AqYfvkk8wBZ
	 AC9pzjN8Fwujx3jalKbt4k5GyLonIouQQhppLCCD0nm7vduWBE1qDFuEeYoVx7OKSg
	 2nleSg1HlxH1VXIwnl5EItxEjaXeoLbYXNuamttdbJ888dK8ZuB7jUvhPO6DHOaiew
	 Mt4lKQidQhbfA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C001380045F;
	Fri, 11 Dec 2026 11:58:19 +0000 (UTC)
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
 <179699029788.109242.10893588118502616021.git-patchwork-housekeeping@kernel.org>
Date: Fri, 11 Dec 2026 11:58:17 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v9] rust: spi: add SPI driver abstractions (2026-12-11T11:42:29)
  Superseding: [v8] rust: spi: add SPI driver abstractions (2026-11-14T01:05:04):
    [v8,1/3] rust: helpers: add SPI helpers
    [v8,2/3] rust: spi: add SPI driver abstractions
    [v8,3/3] samples: rust: add SPI driver sample

Checked 267 series in 2.99 seconds.
This project currently has 17385 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

