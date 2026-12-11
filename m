Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030008;
	b=T4c5Mpouc9OcXrTON5ULDs5rWzLbXXhKgSzCV9lPe+cbxg2BOtrMutIKTV0qYnt500JW
	 jSzS336A4vzyZmPG8pNuErGBBzxsaZuBrZeaFacPPWCIs5/q2GEG1d1MFh2Ttd0/1vVKo
	 kl1s6sl5uWaO8Aj/p4CcqGh4DAvs7tRw6iPU34MSfuDZi2YdAts6pDzOKlvAieTusFSoN
	 XDpOVtpws5lSpphR7RZvlOtamx2wdzlZ8DYqWvskXFVpG48c00EOvOTI5kr9LOLYy8hlh
	 VrvVvm2u+dKFtJ9wcNsTUok5vf0AfZ8HadpRL8qJDbRsfB15iGH/8XY91Fwq1jyMTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=+BMqWLgRDDyrnsntE21otxqrTRby3JdUQSr72+5typs=;
	b=R5nImhVTOxoVasff4m7TeLlZ4MQfB2OpNyda0TDNtOs+uVJyYNq/bAg1Eu/on6/nvYvJ
	 OF3uKwMveLh+yh6Mmd+Nqw7mbcdYJoo3ttOpyKQ7wKlJ3vY4+HUN0zaJASP+hOIIb3JwK
	 gh6Oh8oTDAHZNyQZZaMbtq8hFHkKELLXuuzqYb5LZUk0OKcVIjWo5nIZqkreOovauBQWE
	 0HjI/9/TBV1iST4p9WUtLXz/vPom+mrD3lhiexTOUwQT8h96B/4557LGtEy8YGVf5sN1r
	 AiuIRaZzDRy5uOfauRAT2mMPJbRjs5WU3CNHjnY4XJDJsJ2JQPT1/hv+orUNS+iH08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frDg88Cs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B24606A338
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frDg88Cs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75971F01562;
	Fri, 11 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030007;
	bh=+BMqWLgRDDyrnsntE21otxqrTRby3JdUQSr72+5typs=;
	h=Subject:From:Date:To;
	b=frDg88CstU66921Wa5Ill4Dh7b9IF+/mTBKOuITl06xBay/mnXRB9+jEIx5cdl/HQ
	 Tyq27UOAZnhVhqtbKCrFQ+whM/UEhgpzChnFvOzfgGBq3u7nCXXl8d8A5oqBwWT4yt
	 nJDgWILB+0RtCgwI9Ek5xz4A104iMbYifCSOsGhc57kfJw7PGJizGMBNE6n3xVG03U
	 Kg0mEULaSiBT58QGQ/VmnvQ51cH2Y+ZGx7J/h8UfcIGPR6JamsPWDVRz2bauVPenF2
	 cJFGP7QZ8Me/NJFIz08h6RLRAZRnYK41Neqhan7lGDhpEbSbUw/ivPvGmuubfnF59R
	 MkRB0uY+sTV9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3E7C3808236;
	Fri, 11 Dec 2026 23:00:07 +0000 (UTC)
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
 <179703000654.1001318.12608869855785498769.git-patchwork-summary@kernel.org>
Date: Fri, 11 Dec 2026 23:00:06 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: virtio: fix DMA alignment
  Submitter: Francesco Valla <francesco@valla.it>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1239845/
  Lore link: https://lore.kernel.org/r/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


