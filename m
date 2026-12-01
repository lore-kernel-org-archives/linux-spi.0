Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127012;
	b=SOIkNvwfIq0wMSzEjQxpJxkSXS7eyBdQi+zUlWvkcg0t8EPAKCwRDe+NssbIldWhQyjH
	 PTq2zikVOLNW24JlZZte6etocxkIQuKQKU9KM3u5xvAkFr+JDP2NefexDFdCL23h+W2Dz
	 Tl8QGIjm41LgSlrr7lESpta7zLkF2l7HGIGBdwY3I1xZJ+fg8e7JQdigoHxiDa+snnItD
	 hlSJawUcWKu9xpOdPCDrJlHhRH4fYKdVjO+YBgLYkzcUeN0OTYMk7nmv9oye6ysIf2pr/
	 oNW8B9LqkS5nnOK+YjC4QOJZCufDkll+ZdTL/ggux1ES7fqmV2ECSwkmByiSL/aN8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=GZvanvYDs7a/Z/nxGMRr+L65cDRnlKWaEFoFwGE7iZA=;
	b=DqnMefGWDmoNZLU2aRDwKJvbN1ffhwaSHSHnMlRAQMEK8Jc8EQxqP+bK8Q07yAWkyFcX
	 CFE3+cZrzWvXsLm+eKyQfy1RiCw8u9Jw7gNT9YS3txTi4Eae77g5zf2vR++Q4Hb6dlAPz
	 L5Zq7ufi+wiJHfIK8caYCH6IJjZNsRq5VxSQRE6KDmSGAieD0sYDumyHCeU0nyuDm4gbL
	 D0Yi8TAS9VDcQg6VkR70IIn+g1hlEVVPl9N/HOiHA1StdQBcpHYB3Z6VwcoIhIDpmtSVY
	 MgcKVlI4aiKTzbY8IZEzU+8qm0i57HUX7TTaoBncwLwL3VwXrMcSmK55zSRESpaVkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nbw6K7C1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C7E606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nbw6K7C1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6438E1F00898;
	Tue,  1 Dec 2026 12:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127012;
	bh=GZvanvYDs7a/Z/nxGMRr+L65cDRnlKWaEFoFwGE7iZA=;
	h=Subject:From:Date:To;
	b=Nbw6K7C1AT+zbMW4Tqu1c9yZc2iZmVLgcALb3LfNXN3gie//luvj0gpYcGL6fGi8G
	 SIa51GAfX23aIW/U96+7M3J6P3CVO1d40+b7ulEwH+kZDxvlhu7mJVfXzylXtrXjsc
	 /jVwPvk+HBBi3HSZKoX7jMchaSHeXD6mwKYeJRU/uIMip00lnpdWtRHI4IksIeeZem
	 eNnz/gUWXEIGZJCyzwt7ID2BecH0tS1m5ruQxsCQFSFSL1HQws8EIlc93cOl9Q5b7k
	 hbng6kk72QrGJUDRE+Db6P69bFZHbL5w8tmGGc5RzrOLPMJywZoBHcco0VnCjVUC8C
	 IMphrk+TCq5XQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 36DBC38068C0;
	Tue,  1 Dec 2026 12:10:12 +0000 (UTC)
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
 <179612701075.231696.11201802080735523254.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 12:10:10 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: cadence-xspi: Fixes and ACPI changes
  Submitter: Paul Cercueil <paul.cercueil@bootlin.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224655/
  Lore link: https://lore.kernel.org/r/20261127160759.249979-1-paul.cercueil@bootlin.com

Patch: spi: amlogic: spifc-a4: fix typo in a constant name
  Submitter: Gabor Juhos <j4g8y7@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1227201/
  Lore link: https://lore.kernel.org/r/20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com

Patch: spi: sun6i: Release TX DMA channel when RX is unavailable
  Submitter: Felix Gu <ustc.gu@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1217530/
  Lore link: https://lore.kernel.org/r/20261121-sun6i-v1-1-ce211aace0e8@gmail.com

Patch: spi: rockchip-sfc: Only use x2 clock rate on version 10 and later
  Submitter: Jonas Karlman <jonas@kwiboo.se>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1218862/
  Lore link: https://lore.kernel.org/r/20261122174357.1295391-1-jonas@kwiboo.se

Patch: spi: stm32: select GENERIC_ALLOCATOR
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226757/
  Lore link: https://lore.kernel.org/r/20261130124050.73934-1-hppiscas@163.com


Total patches: 5

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


