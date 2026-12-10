Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861406;
	b=GvxTNeoIAB89WTRXeDQFD9RVl3HR2K2jx5MxGroe+WZRxihKaRyu3NsmIMz7ImXuCohQ
	 FCFVsSThcpDbEAN+0dX+OqEYcNjH7Oce9E6xzEIcjpWwjSEu0ipg2dCOKqvBQRJFSxKn2
	 vMcIayGcpDS19ygsSQmRwtVYigAIyDdG0i0TH3fyRxCobkLYz/K57PZSBJvGmKAyirRgs
	 g/JxrCvCo+ncmJ+f3yy0v5U/cCAtC6UlRGkjKreNJXhv5EEgg8XuyvH008X1UFSjGntBL
	 ocPFvV37gVTGsCqiS4tu5f+ktZshdiWgUotKMMQCv0fl0ubitG88bu0dXgYk2dFzYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=g86QQc8Vk1d2pNqrTcu3p6/Etoc9DzJ4c9Ee7Ohp7c4=;
	b=q2FpF5pPvm1Yiw0e7eEkgNBcTw8SawqtpIQ2rdLkaLLm0c0a4m7S0HwMHmRi/8MqwoIj
	 qCJ1W4Xf2COgm9tYabJEw02zvVOjDfeG487nJjROoNUoJKK99q1LMXHcTAkxarMbRH4+V
	 pq3ORqXfFBdnz1JuzPNHb6gvEQugp2H+mobQEgd7RAmlh9dUFdbHMm2M3DSo26b+q3DUV
	 HJhCT5XFfGbYorkYjxZ9QRLPzgsYbmnDcsmxjM+TlIEmzPlByBn1zRpY9QzrhP68Gqzec
	 FU9kOkpZj74FUdHKRcigaMRfzUaWGaQDhM2+01LW5AmQLQF3fZBpjQk9usSC3xpj0Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUNMVxLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF698606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 00:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUNMVxLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C971F00A04;
	Thu, 10 Dec 2026 00:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861405;
	bh=g86QQc8Vk1d2pNqrTcu3p6/Etoc9DzJ4c9Ee7Ohp7c4=;
	h=Subject:From:Date:To;
	b=CUNMVxLioYShiKIjW72gZmsf+xcyYgeTb2zKBrcyUc4Y0mAUVkqW2O0D+Td1mDAbs
	 LniynAvn9OEJPW5cIBOf8HmEJOKzuPhEk2BgiiIHhiOadD4hUyzV3dbWhcIbO08F9J
	 oOmfjcFLv+kCTc8jwsKUg2PidOppvDbitQyX4G1adyieiId0jCKz6w40wqAcJj1lGv
	 M/0hTaPGQGISewpoOL3ejU9uDfbDaRKB6GCDP0pfHEQM4x+MyHwLaWsiOdpU8x1Yvp
	 KSWFiRreAHJf+mY9tQPtz3U5rKJfQSGGv/fhejjLVGhyofTSPD/jtFxnCxydnAgPrv
	 RJcVcPJm9dsRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5D1FB380AA52;
	Thu, 10 Dec 2026 00:10:05 +0000 (UTC)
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
 <179686140377.2709786.8702092292723656249.git-patchwork-summary@kernel.org>
Date: Thu, 10 Dec 2026 00:10:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
  Submitter: Aryan Sinha <sinha.aryan03@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1225197/
  Lore link: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com
    Patches: [1/6] dt-bindings: spi: mediatek,spi-mt65xx: Add MT8189

Patch: [v2] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
  Submitter: Aryan Sinha <sinha.aryan03@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1225222/
  Lore link: https://lore.kernel.org/r/20261128151643.16934-1-sinha.aryan03@gmail.com


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


