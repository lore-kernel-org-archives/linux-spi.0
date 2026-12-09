Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817607;
	b=eodofNvQQq9coYz4nm55k4FqrnWlHPv0Xf/n9pCeSEsJsm3P+IPso8zCDpHtqaWvlQWE
	 Xg0JAY4mLrZpmBSnAcRNaQOXdZkHXyjMRxrvhKnsWEYnDcGPsJuJqDkv7gvdmKBuJswn+
	 6L/qnHoR1BWCvMWTPyUI8BEPFk/4912F/02L45KxFzer6jLcEcDWZVYEP+smzZPS09v3p
	 1+0MqCOwAGWFdKqO99wqG4alzgthFWE4NvbzYc+FMDBSPZPK+ka49LlIoEQNPWpm8PCpW
	 XLtYfMULO19QlVCGoFIKQux0HClKFFgZmA/uU+0ePGyEgGnmp2g4EthNhhbwYjrVdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=IvyvvzM9CwGyTCKKaY+65Qra5t93GcJMGKtpIq3Jbo8=;
	b=sO1EWrm8qfJJi2x+nGg0yP5FT4juE9vohmdL6HR/pl+wyFgi6FUokX055KnfHQXCj18D
	 kJusnmHArxDuqZLzzwNtrX5G9JaKkeYiuS4uDmIdE6MbqHzgXC1/M/Yittkt4y6mc5CxJ
	 jz89iMmwCb7iNJ2JhfwBcPtBJLo5z9zjAHCq3lw0zL/0Eho1Xl+2OSxUclzKiT3GzpoKU
	 kcJF1tPdgSlKA6HyqvPjwpZ8t3VsfLJJxD7420wPnS89UNn9urcg58C+W6RV2dBjr7NAU
	 zt3FkwwV4mBL8GV8nFpDaHcsHWOhCaUw+RFqwVMS9o00UFnd4TDuYabPhsR6uYyq3/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Duxzuhjn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1814606A32D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 12:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Duxzuhjn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319751F0092B;
	Wed,  9 Dec 2026 12:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817607;
	bh=IvyvvzM9CwGyTCKKaY+65Qra5t93GcJMGKtpIq3Jbo8=;
	h=Subject:From:Date:To;
	b=Duxzuhjn/SLqn7Sq7hkG4JqmdZrScsD+ywsh4KZY1+A+4YHVhLL118PE9/sG3P49G
	 exdk1vXxM7Rdht2z3GM5+49HjsmOOy8o/jGQRBFDcwgqlxBhmHFPL+riZHhwI3ECUy
	 sUmuNMHcEIZJ9Sj183Gul4Nms72X46XAepMvvakE4i5qi8LfoxpP4uY9rbD2uwFv/L
	 uZlTbAyU5BRQb+J8WXafGMYvWzBZHFrXPOVlGkCdHMj6i8U4wp3QnLlNysot1PnEER
	 9l6SH8mgTtQhR/2Pl2E2jBdcnmJBqTaIni/JO96kWijVbSpNcsl6uv7spL423GZpd3
	 3dAwFqVs2GF4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CCD73809A0C;
	Wed,  9 Dec 2026 12:00:07 +0000 (UTC)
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
 <179681760566.1836506.8457139250363544450.git-patchwork-summary@kernel.org>
Date: Wed, 09 Dec 2026 12:00:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: dt-bindings: bcm2835-spi, ARM: dts: bcm2711: Add DMA to spi0, i2s and sdhost
  Submitter: Kryštof Černý <cleverline1mc@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224593/
  Lore link: https://lore.kernel.org/r/20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com
    Patches: [1/4] spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


