Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226005;
	b=4J0SrvZNZ5bKk7LvfuHvn+IT2OVgAuBhEZ+AcnGJRsRvlOANehBZ4wY8gdbBCfMV/owg
	 7CI+JrzDR3ysnzdHphYpNK4bm+QY4klNeyAtZKWr2+fIlmtM/pyo7jtAr46Z+cC2OYG/I
	 pr+P55WnyVNt2fizHF14tjMH6NIVHrzhDmuhbuhzNIfRZ3TOMP43ikrxw2oApgdg7HsGc
	 Ke/n90qvxeA/MpSTqgmmaMfNTgO+ZIfZyUzC2XS7Y7PzoFn5rQNKWPcsLrce50Nsfnhlj
	 y4ciKckRaPmfINJISYkkPIdyEvD/5vx8hcUbXLxQjzEs2nQkNmwg9wmR+4BPXsLGY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=3PyjJDNUfKEjukKA6IS2T8/KkE799FIY13jFa/DEeH4=;
	b=IWwfM8Yx7HDN29hE1TYJAp2J8/NLkuH/PO3XyRVkfn74jFkvjXx7zSHKiIX32mIVhURd
	 BUuqw537yYR2LwfFPqnMRdCfD7D8nW9PD/cDpTbd0j8fM5MgDSx49DudM7axwLp3JYTGx
	 xGCJdpA14xLCL1EOr14PEpv+Rwd2fCT9YNVtIOHyET/98NfsDyYgc8n6LhETXnKMBWYED
	 /oDogPafcWZt8xM5viaKBnVV2qMKCEqGn7QPh1g57JKNZ0nv+EGaj5NjS8T8ExobyUN/D
	 PDTbuB6CNIUTu1EC81fAOBXVYaM0abHTCCRhFPiX3bSA0dQKEXIUT3dIYZfrk0LW1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJLFjmCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B385C606A31A
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 15:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJLFjmCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206251F00893;
	Wed,  2 Dec 2026 15:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226005;
	bh=3PyjJDNUfKEjukKA6IS2T8/KkE799FIY13jFa/DEeH4=;
	h=Subject:From:Date:To;
	b=GJLFjmCTmD4a/GFrhWbrNPPrQ6OOaynpm+wXoj9z1y7N3u2zdRF+68S78Zvfz6sUd
	 5vL0BhnBpk5clz4RKxl6W83A4OrmtiYEI47QRd3HwkRGokQj/+DFuaJDcso9B852TC
	 RfKo6iVCz73u0Am+0z2Iiswl/HT2l3qZq3q+VKqyNEcRyEgtAhvKQankdedo3BR7ay
	 VUiuaM7bxVQpuban0N0tBPG3lqcg/TEBncWeEc0WQ37K6pY7nyP/5tChCQ3Vt4g+sT
	 sO6UKGxyNgKWQ2KNMZq1XrkF7dylsAYm3hK014W3lRriZ5AGonZ+YiVj4Fu80VkiaP
	 3JL/Dk4EGRw+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EE6E63808235;
	Wed,  2 Dec 2026 15:40:04 +0000 (UTC)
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
 <179622600354.2012836.7220023445596186459.git-patchwork-summary@kernel.org>
Date: Wed, 02 Dec 2026 15:40:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: Only use software node name when explicitly provided
  Submitter: Dmitry Torokhov <dmitry.torokhov@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1228975/
  Lore link: https://lore.kernel.org/r/20261201-spi-swnode-name-v1-1-7eafe51b0d0a@gmail.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


