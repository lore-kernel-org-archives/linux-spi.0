Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290805;
	b=WK0BJ4RH/NCznIQNaUhylL/m/Ljr1rvgJZiEBxHfQnd8Xuqz/VmAgQS4EqLGrr208frs
	 SMS+ArhF4JAtAfsEcltxAVJqqg9VD5l3K4J12jh1e9vqs6eGdRbjJsTMNdNcrW0yay+iE
	 pmvo7Oj+icMDhehde/evlKs6og3n1xQvvaMbJ3M02GFIUtK+Owx84QzgV+bfpuD4M59rM
	 +j9TwAx07mEyE7OmHac4GJU9cN0Qi3TsM1xa2CAIdeev79/jaaU6/1BmXC2x0lijBWgl+
	 E4INYrwAQZZAQKJg+hxJN2HsyX8uCzFuZG8dsnpQDexHQSS+9ia2Ar8XiBi/Q0lLRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=4xIQPxApKrh7y+cwz0HxyRLgpciZ1FzxhBX5vNzVo7g=;
	b=1ubbYLeNO3ewPiQUwwdgj+YXzwULULN0JEMwB8f8FnQK5qBguI8yZ1Ai9Szx5fvZO1cQ
	 hQBO95peN6SspH49dnXL64HavwU8sSx5rkrNOfm2kkHNievXJM//O4GXnNpvcR3odHEGk
	 IbNyF/Cj0Y/qe8cKqhGlyhURJp5Qce2Y02JWigholh3fv1j0DHuwTgIPwzYj8y2PScEoL
	 dN8DUUkJ4Oy13d+Ej+wvEjG5HO3x+JN3MAULGo5pQyDmviOas5GN0trAZYvdQQAeKVP8Y
	 JnrUj14dCdgahe3VDGKKrFVymr+nq4pNABj9SpHSVWxBJ/XG7VGe0/bzsmd3UDpR5iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSM1+jnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52851606A322
	for <linux-spi@vger.kernel.org>; Thu,  3 Dec 2026 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSM1+jnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6D61F00896;
	Thu,  3 Dec 2026 09:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290805;
	bh=4xIQPxApKrh7y+cwz0HxyRLgpciZ1FzxhBX5vNzVo7g=;
	h=Subject:From:Date:To;
	b=TSM1+jnJH48qRW7/Ocj4HY4unBNDQ7qqU9wNjorzJt6VsbCTb7wvDv6Zd5yetvtWT
	 hj4T39ZRWG23bC0jS37uEuaqCgiI9C2TcVNdVTbalfsfGz9SkDul2gwTbLJX/GQhXZ
	 IjXU0iDsxLZA2zNxm2L3t15s7GGbSGs0UvL4GyofL0evYAgSGQFWd920NWCwaeduxz
	 9ZZ6mLfBPu2WJ5fkSyBRb8Ct4/fSsR9Y1+NtCqAj5vAivzo+s2OMjv3gcIjIuSaUOC
	 uq9GN3Rifd66Do9FVuMSnn7bPNcgphSOeLZkYkiW4jkuOGro2cQ5NljG0hXTBeK0yM
	 0HU+9xt5u3Z0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EDFB23808236;
	Thu,  3 Dec 2026 09:40:04 +0000 (UTC)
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
 <179629080358.2484203.18372813354268400525.git-patchwork-summary@kernel.org>
Date: Thu, 03 Dec 2026 09:40:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: [RESEND] spi: Fix controller reference leak in acpi_spi_device_alloc()
  Submitter: Ma Ke <make_ruc2021@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1229120/
  Lore link: https://lore.kernel.org/r/20261202083152.1807102-1-make_ruc2021@163.com

Patch: spi: spidev_fdx: Remove the unused verbose counter
  Submitter: Sasha Levin <sashal@kernel.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1228485/
  Lore link: https://lore.kernel.org/r/20261201180855.740952-7-sashal@kernel.org


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


