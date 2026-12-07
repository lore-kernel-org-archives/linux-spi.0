Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648420;
	b=0r2NthGxjish8kDw7bkdFUPQ7v8enT+llUuhjGsTnOf9i8w/ve5VHXw7oRAhstrMk+Mh
	 AeBeL6m78Q9k0oRgTfPRFIFnvXMVoKTPDu9wCHC+MxFNJHKVCaye5SulQAkSnCHb++QXN
	 X9bw0gRB+lyZ3y94HDglVSjCQnoy5VtQ1SUYMs8qesqxagY+cWVvrXppsF4Lad3uU1HHj
	 h0fAQnA4tsAeatYdvCKr009Vsfg+AHc88UOaBi0BclJgWz7yszYCW4z4IJqF4f7QV7Ze9
	 6id+k6aaCsopg4vIt0Vk/7r2nj8OB1OIopPrPx1hPbnldx28o6Onz9WXN6L1hYuDkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648420;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=6tQ069mjZ2mFlhYjMd0I6EAbqX+jypIY05Ye+9N3G2Q=;
	b=HldJBeA0uhuE1KVrLHzKhzbJKH46rZBm4/098r5Hdnb6RgnjJsxh8JOj51vwmeAO59NM
	 +I+3/RsIPAWXtEOWE16xy7H+5IHMb5lR+aJNHR6bf+3/cVKs//F3LK6SLFayoJ+cWXr/Q
	 BICnc8uEpNMFWp5WYNwY0A4GiaOP6pSHcqfW9dnsi7uWcUJ/njXjHrpWu0Z2kRUWxYdit
	 1sV9kvZRrElEzVOVrJ4HdIBSAbeQ0Kf/X5et0PVMzHe7LyMbT7tg0sccyHp1DHeNKOPaX
	 ABusJmlcmMfZbycQFqUPJUL8xYsz7ElC9q0m9CVaWj1t3NAXBOmUTG3x/q54GvROlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMW8d4Mn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194C0606A321
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 13:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMW8d4Mn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42D01F00A14;
	Mon,  7 Dec 2026 13:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648419;
	bh=6tQ069mjZ2mFlhYjMd0I6EAbqX+jypIY05Ye+9N3G2Q=;
	h=Subject:From:Date:To;
	b=DMW8d4MnvPB31hO9p5XSU3pVTFnIp1MjTervF4EDWdr9iYzbtfWmUFLSQ0/OmwNNB
	 KNF8F+C1/I5XAp0kr/wVFYYij5jWEvlWvyKqNf3LOn0Tz82INbI0ARUpNjnBsJW+x2
	 8FZDZ27GyhdRm2CH/je3VBAgsRjKIeWdjBPBRc2HMeDr7L+bGbQNWHuwH0gckfa0QR
	 JZsxaDxv2otYDmQX0bMswZ+dHty98/nwi/PcYmJVTOk1KjJQet2bsr1oBk9Os1sE+w
	 wYTZ3r8I8fvY1qg2Li3f5Uz9idFgDgd+WCmx13acXDq8XNXMiRzd+JG5HrXC3wv7xp
	 wE0bOutHk/Hug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96E733808236;
	Mon,  7 Dec 2026 13:00:19 +0000 (UTC)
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
 <179664841831.3651873.2429992236531999033.git-patchwork-summary@kernel.org>
Date: Mon, 07 Dec 2026 13:00:18 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: loongson: SPI-IO driver for Loongson-2K0300
  Submitter: Binbin Zhou <zhoubinbin@loongson.cn>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1233771/
  Lore link: https://lore.kernel.org/r/cover.1796607746.git.zhoubinbin@loongson.cn
    Patches: [v3,1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
             [v3,2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io compatible
             [v3,5/5] MAINTAINERS: Add myself as Loongson SPI maintainer

Patch: [RFC,v5] spi: fsl-lpspi: add atomic transfer support
  Submitter: chunyuzhiqiang <chunyuzhiqiang@yinhe.ht>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224989/
  Lore link: https://lore.kernel.org/r/20261128042018.344919-1-chunyuzhiqiang@yinhe.ht

Series: spi: airoha: add AN7589 support
  Submitter: John Crispin <john@phrozen.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1232357/
  Lore link: https://lore.kernel.org/r/20261204185823.3797250-1-john@phrozen.org
    Patches: [v2,1/2] spi: dt-bindings: airoha: add AN7589
             [v2,2/2] spi: airoha: add support for AN7589

Patch: [v2] spi: omap2-mcspi: skip the TX drain wait in duplex
  Submitter: Markus Klotzbuecher <mk@mkio.de>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224126/
  Lore link: https://lore.kernel.org/r/20261127080949.1997223-1-mk@mkio.de


Total patches: 7

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


