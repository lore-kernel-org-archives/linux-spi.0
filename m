Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418817;
	b=hVYcDznJ/eFWKytqB7y7q7yS0rKJ2I5X9diQLZed7/e6gBrtyJqC7+SOSWatyVtJhkyr
	 g33d99ybHNjTgR9+MNAmXsUIQHizqhXD8azU5lZM829NQ31BZLcTZmQ2xhMD/F5nxtTsG
	 cp+qSCHRHY82LM+kRc3A4Aagf2Rmo0coplTTlzNzV+vz9EItdbPvKD5AZno1bm2ZSSCvB
	 MV4RG2XRml6LCcf8RUMiWltpO74bfsf676dr7B/LEBw2s4dlSR7N7NJ4DBiZbHTfLx3N+
	 hpxlJKrJ+TpGumW+A1WOMXKB/mv366PsGjKLIekqzU+vErskRTGlfv4UOPWlV6RmouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=Xif+8lizFpZTUDukRjymluexTWL92ViSZlrzu82k6ZQ=;
	b=b+A/h+mC0rb1SPgJ3L9YD7HPIyOfD4sLzsJ0vYlKOIpvz6gxJOKu9jTUnFSSfNaTQ6/6
	 pk1tFI8ZkyI0+ALkcgeYvM+TpuF7DtZv3X47OQQw4GVyKw5RnXx0RVMOuuzH1Rt9Hn79M
	 ejGS9Xf8fxz+A5d7K7BIrdMl2qkH1/qpPHvxUQxCR6IV39luX34uP2WuDDXI0nZXql7sV
	 JJa+LYaAZlKHr3XsK8UO8pU9RoHHyJ60/YoiVwNrSwmGedX/GrEoAIVC6MHrnTPaJfxJl
	 keV42cWcflsQPybJ7Txy7buto/gCG4aUXnnxJ4hHUBDnSCuUrBCy2K/2mwV27qJzruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNVfZMci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B594606A329
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 11:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNVfZMci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665491F00936;
	Wed, 16 Dec 2026 11:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418817;
	bh=Xif+8lizFpZTUDukRjymluexTWL92ViSZlrzu82k6ZQ=;
	h=Subject:From:Date:To;
	b=aNVfZMcinB5a94H75qhn0fQJFp3Hhv7988ObfpqNcMqkPsoxfgGkbesdS465hreuf
	 KJk2YDMtOi+tZcGoI+LSN68ob/wGA9vquAffoXiKrYJY02FIJDDCJfHQEzfht/eV4T
	 +JjORbjVbFh7572hv5DsfnJKDJzlQ+WLafypYKEMxDqvQXN7ueu/sBSx0cn+ZKRPLA
	 M2pUPckmWbJM5+MEh37nK2niS59uRXWnRnu+eLjgmNu3vgvLvsxetcaeWHfPXsXFhm
	 RVkfaNstpsrbp0Zijipi+B/Z858396yLBmldqGrBEPEtqz94AtxNAnhDINQusnl1oB
	 zmc28Lfr+5jkQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C2F392ED71;
	Wed, 16 Dec 2026 11:00:17 +0000 (UTC)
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
 <179741881590.1068205.11033529171743195284.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 11:00:15 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
  Submitter: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1241783/
  Lore link: https://lore.kernel.org/r/20261213-aries-spi-v1-1-24fa14a70412@yahoo.com

Patch: spi: gpio: Move SCK to its idle level before chip select
  Submitter: karpacho o <karpacho8@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1243548/
  Lore link: https://lore.kernel.org/r/20261215-spi-gpio-sck-idle-v1-1-6183fda950ef@gmail.com


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


