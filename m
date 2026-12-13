Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129742;
	b=XZSDw8cuyjwr3rENfa+tbDZbzEtqBwuvuA+xCT9k56vy9bLsD2vLVlpEDf3RRLjdgcnY
	 xH26HKda+yo1K1gUdRYZ+rZ298kXW7vgMRUq/VoaUcSpWZowVQ3oKbgHzEjatL/dOCWm/
	 uggESVo3IJ/+wafnt9BS35lcO79C1NiZIiMHWecuQAOio6bwWOCUSFaXEU1qcYNDg+jRs
	 slEwxZWvIpFxbqKPoLGlYhlqivWy7HKIIYp/x4MlDrrFKw0NCONfD4qO7MnHK36W+jEGs
	 3YyJhia2CrHwpbS72UsOJRSWiAecC4aoo9KsbD11XwDZtX/XC/7kTRtyVvKu51SfVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129742;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=VLSqCwW5/+iYkH3HMFJfqQASXu5jLS1wT5fkBnxzfS4=;
	b=tR0nyJ7A8soTFxSbYrW8dw19aLYbqKFWSTg5NlJvHzxAiBbp7pPVHI+hYQNupOb2PfeE
	 NudwZpBiwmo8/3ziB2CVKBvlavD44oo6j34OQBMYLd/kOO4ExB8o1ryHv5vdW2bd3SC7f
	 NllNj+p+nl+VtrG/w98MYTFlXZYf9707aeGKJqBPl/SuX3K4JuGJ8HU/GH0ei+G+Oy0nx
	 xnNQnP7RTbfLiFhyHeIs1ziExlIcUqneLfUo1Z6ov90ygUJoTTDx1XX1u2CWS/9taApNV
	 JKLjcrI0O8sgIOORqNdmqckxsb1j7eRhqhA54V2+Kelk3YHiUshDvrED/idP9fMjQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX1yw+kE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1A0606A682;
	Sun, 13 Dec 2026 02:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX1yw+kE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260DA1F01562;
	Sun, 13 Dec 2026 02:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129742;
	bh=VLSqCwW5/+iYkH3HMFJfqQASXu5jLS1wT5fkBnxzfS4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=SX1yw+kEl9M5UF/XCSa98w+Oeln4q2c3KujyAMxWtt/o+zddHvGRou6hFuM2AlN9F
	 C/z+XLrnNacR+sC21Oum7FifQaRVlr+xfKBiqaz+n4VVRT8M+jQfBOTIfeTWTOB/sw
	 Pg+tQsiiAwGDmxMcTtbqqd/4WxpRQlClgCEs7fZJevWAdEOWCkCglMMmh4hJChvg6U
	 j9/cQ+yJSASq6bSGXLdw3hwgPpHd0yOt4lSe0CHRgc9fA+D630rGWSn6t98F7WfNmC
	 pzmTLOkSkbMy0o7aJ9w/evMCDnTw9/F8TrK5Ow3TE1VvZQB3kB6W11aIlV5/Xoi9o3
	 xkMhPc/6n6zbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA083808236;
	Sun, 13 Dec 2026 02:42:22 +0000 (UTC)
Subject: Re: [GIT PULL] SPI fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261212112046.885E837CACEC@traversing.sirena.org.uk>
References: <20261212112046.885E837CACEC@traversing.sirena.org.uk>
X-PR-Tracked-List-Id: <linux-spi.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261212112046.885E837CACEC@traversing.sirena.org.uk>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc6
X-PR-Tracked-Commit-Id: d59338d3f934033afa4c1ef9c28041eedae7aceb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c732d962dffb0f8f5b2f42f55221cbd3fef41da0
Message-Id: <179712974064.1597911.14332011594752001243.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 02:42:20 +0000
To: Mark Brown <broonie@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 11:19:23 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c732d962dffb0f8f5b2f42f55221cbd3fef41da0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
