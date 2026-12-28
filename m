Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485606;
	b=3++/rpdcmpr8EGnWLRkXQe9Zcv5rU1lO2/0axMCwu/4+jkd4JKz7FWiE8TS4Jx5Dm8hg
	 yDCJqotCHtwKZ2u8Dxh+/W2V2xxuM27H8lme56IvKAWyWRVerEtRokZ9CKWqaZ5+LEivb
	 AEo496DX6E1wOub4wLS8E2CdEcJefMByOYr0MjHaPJv8ejFYN1XvuFdY97WXK6hD+YJhr
	 d7uhLw6sszlXdFryZ0NmeDyAQYyOThPeyLmI9YZDyGuZB3MY2O3QRndHnkriNxCcY6uXp
	 QL0QQ3QiOsYiNaEIxxd1FdfPwE6YDc74gqqMroc/nG1Wmx+B1RRQJ2BzHUfMu9mmHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=wKvRROSvgnbkLFcHSYlFGRL/h+HSXRB32Sm2Awi14bo=;
	b=NWVFJz+AV2TC1eaSf6ouy3W2wEak+BHYaaGYvwjGbn9rd30T0bfbKCYn7HpIyno5G4OZ
	 7ck6AnFnYcXqw8v0FRlnDTRUp0ONcZ9PYBhQntlhLROqvVmuKGBiiGh3vO+EsFFkbO9Dx
	 G0bL9Ia2f77CvqvzvKECeY7H1sqtXp9gijcsH4gVM801ts4yKTyt0B+yXBxod4fn5VD3u
	 1UxdR3lC5i+VSW8ksgSZ8lnD+AKUNZBNXOZin5jvzPv+kwcfW/Smx0oF70LkHfvuf1ROB
	 Dx5tUMmQpoku6iltL/UDDsmZqZvigieDJwVvVhciekCTb+ymKt+VOFukNmLXwDB8guw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5AROY+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E023606A31F
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 19:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5AROY+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6881F000DA;
	Mon, 28 Dec 2026 19:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485605;
	bh=wKvRROSvgnbkLFcHSYlFGRL/h+HSXRB32Sm2Awi14bo=;
	h=Subject:From:Date:To;
	b=N5AROY+7sezYgwp3H7R64RcBGn6VpJmBl6JOErlYsEXI3tfe0k5tKMrfp/AP6Gr85
	 fo1FtvN4zzB6zcuRqi295Asuhw6eDeM1H9s6tHL05ilxwUIKlrwBqM9tsrS3DHOmlM
	 EDVdJIAZeFi8e6fnNbkRLgiE0klz6f4ZLMZ8yRrHIlG/054rDDZut+KdaWLcGxHA17
	 f5hj74AFxsOGxl/KRlBNEjI6HoDhA7DbqayJR8paNgVwvWOgAdSiqK5fgDo5M6R3k6
	 aF80ygPmomeM//L/idgiiNk3hlf2CGLzuv8TBWaooJ9c7qNTAiCuoqtOSSNbmLu+97
	 zBAVNq2gf9C9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7C0D13931060;
	Mon, 28 Dec 2026 19:20:05 +0000 (UTC)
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
 <179848560410.1938397.6025139083773102098.git-patchwork-summary@kernel.org>
Date: Mon, 28 Dec 2026 19:20:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: airoha-snfi: strip plane select bit from dirmap offs
  Submitter: Vikrant Yadav <vikrantyadav4802@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1227112/
  Lore link: https://lore.kernel.org/r/20261130162743.12168-1-vikrantyadav4802@gmail.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


