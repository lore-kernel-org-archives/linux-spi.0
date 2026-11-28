Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903738;
	b=Urtbm6Tr3wQg8M9iPnxWDGuheLE6JH2IYYbEsbBb0wL9BRHfldsOIqshqkBA2uIG1ZNd
	 Z4R341iAbYhM3UPCQeNpBap/n/qPd3evVgVKeZFojVLQjj8dhDzTaoSQZUyj1ykcDwGNF
	 t9WcJb9phevyHPI93NAQuqQ2hov20sdarOJWlKVnfJyQux0bSwkkvnxJqoaH3M6Pltlir
	 Kusw0h8p8+MRMEc1eKiRelxijc8dZGnfD3bzoNxebHeQb7kjtJ/yaTmj4eKSTzxm2rp5N
	 G3HTdZWijLPqJHycOj1qHiIEW3CH+jqd+DipOZkNXUiNgyfV2Nr5FcaT2EPqU2GAmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903738;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=QUwZrvGtckZDskyTPwVLiQz8mCpMJnnBMRyEZiTLfD8=;
	b=nl+ag3EfRDnqUNS+hMGTtfsyjEcIbM/LulJf15U3bxYbUDpK2sdX5lpCZrcmiPHBd5+C
	 ThQMVul9Z6EPFXSc0VZkmExJ2UvC/9pJaGOw9b+DK3HOWQ+Jum8/eJLrJYgmJ9qfoSMgw
	 bBw5j1vaFV5Q3ySFPGeVU0vRUnz7X2DBK5nM7qpWpBrG37i4QjA3IFXoaj4tEkyNjvqsg
	 //XTiYmJq/v5I8zg1ZJ8K076okRIwd3hGZUGMs48xDn4lMpf0rMiyqRqifEneaA8OD9Dv
	 uLQv7sPAyM/6qap7SW1bE9tOx5jODDLV/iiAskS4sCbkYmKp2+F+QfcJRRoIez5+Rjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0imZBCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FB4606A324;
	Sat, 28 Nov 2026 22:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0imZBCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129641F00899;
	Sat, 28 Nov 2026 22:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903738;
	bh=QUwZrvGtckZDskyTPwVLiQz8mCpMJnnBMRyEZiTLfD8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=W0imZBCw0CffWaxLtvyh+AL9J+zHKKbhoTmIQ6BtwDKRd+qd1Ca4k4DKNBMWsHR/P
	 NTeRomHZzzt6paynmVtToVZwTllWScqNdJqk3EO2fswnkxDJ1AS3046XrWPHTndmTp
	 m69nxGO6I73KYiIMNkI3+H7Aqy8BQsdHqzy/SM0mVfpWM5ta8WX6M8Dc3Uljkwl9am
	 Hfytte3aXXY6vuvcFG7pOPhc1t31GH2iCEQO4x3m3POXRsJAiFwjk+VZBDYjH+tl8Z
	 48ctYcWwUAV+6q36/FRUynjYumdnO0r633NjATCQHfUd+AHYlF5nZLqKEBwvA/bhYA
	 jahgBeVXF2tRA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EEDD5392B1C6;
	Sat, 28 Nov 2026 22:08:57 +0000 (UTC)
Subject: Re: [GIT PULL] SPI fixes for v7.4-rc4
From: pr-tracker-bot@kernel.org
In-Reply-To: <5fcbb185663a76e9668598adc3d5d6e7@kernel.org>
References: <5fcbb185663a76e9668598adc3d5d6e7@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <5fcbb185663a76e9668598adc3d5d6e7@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc4
X-PR-Tracked-Commit-Id: 5bb070e3f968b58901b5899b6a8970042ecf2882
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 946d9ed1aa021d572467a1cdcdc2991f89b788a1
Message-Id: <179590373640.2061507.4242869147373845750.pr-tracker-bot@kernel.org>
Date: Sat, 28 Nov 2026 22:08:56 +0000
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

The pull request you sent on Sat, 28 Nov 2026 21:45:04 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/946d9ed1aa021d572467a1cdcdc2991f89b788a1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
