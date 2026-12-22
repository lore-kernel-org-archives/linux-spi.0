Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903977;
	b=IRnFUoOM/9pSrjDVBOFWC5Y7Uhll5fiJUZO79zsrI54gqYxysO6+9dpzH4LQHApfKdV/
	 8UvIVxnZjCFrirwn1i0N27VVSBLy99b8jRboUFNIkhUTw10HY8qtCRcLhz1wUBSkZUW1J
	 FNwp4xzgnccbn/uhdTE1I/bE65hZVrgQSsznPma8cneaTKVEWZzA+1gML/PUSkylkGeK2
	 25lIZB6qfa9I3IyNTbFNrfioj8ofJ4Ux6JnViJ4rKwT7UeHuT7/jsl3jbcdxu9GmQy5fF
	 r6f4X0SdtvQul5DgykgV7mKPjjMnLIXTfD6iLPNVBwokWJkv8PIrolhBbFpANyJOFuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903977;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=X30Fa+4FXUwK/6hgM52alvYRmCkSk+v6+99zGb9P9+8=;
	b=RaYSnGBaCSrEBPxgzDxECtvnKhl/LVf9gmVjIeWwWqdbVfkx1pPdzdJ44vUfinGE+mo/
	 jknCSEUCuSgp1jD3CI2ftjMcbSEea5rNdQ9t846LsKafteVvPkrARlF6CopjDV+2Gra7V
	 O6QnyRDTFPebTidILxB7ZSuGZh109N9LoTjTU7daJ5EuC0MvfRY6dHEZSsAX5kqPHDhAZ
	 hYaDhD3Ks9RF5vDpWjf4aKXmcTjcMjJ4kYXrUjBllwv0h7fG0YcaJujGWk9JcMuQCYRCM
	 4AY+7+lOolSIa8byzb8GAzxtEfmOiT+LnTJSDpapBpad0U8wzgSnArSrZCa6mrFnEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqrJzfbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D522606A33A;
	Tue, 22 Dec 2026 01:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqrJzfbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F271F000DB;
	Tue, 22 Dec 2026 01:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903977;
	bh=X30Fa+4FXUwK/6hgM52alvYRmCkSk+v6+99zGb9P9+8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=iqrJzfbgT7jDgst3I/iasiNJcwvJV1bUdRK3Y121deE9FFm8Lk5Flwf5AlQCNTqBU
	 A6Y3fEZdxdEOdopYfACh4fkkdA60ohkFcRNbJudbg/E8UXSEZqXNZ7WO/XuZ7c4Hr6
	 WP+00uX9rVyV+L9IsYZrKa92h7wHDHHZxKsGYAQ8BCwVAJt3mjnU5R23+XDpqJTMQZ
	 nEEzQHrHsLwF8puqQgCZts7nNCg+tQK1STeGQl+d5Ayem9cqeUyl83SIQyRoTqfAkN
	 O2TcskkralEkDQLe/iS/AQ6Rl+IkZt+MjrUPNkfNhUvLJ8yvmPTJftQEdgwlnEGM/N
	 BXWtT7q3k7p7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBB73808236;
	Tue, 22 Dec 2026 01:46:17 +0000 (UTC)
Subject: Re: [GIT PULL] spi: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <179787839883.827219.15788104693173761031.b4-pr@b4>
References: <179787839883.827219.15788104693173761031.b4-pr@b4>
X-PR-Tracked-List-Id: <linux-spi.vger.kernel.org>
X-PR-Tracked-Message-Id: <179787839883.827219.15788104693173761031.b4-pr@b4>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-v7.5
X-PR-Tracked-Commit-Id: 42f59c83800974d389e333da97c3254ccedef4f2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 468ec447a28e488f7c0996248d83734ff44ed974
Message-Id: <179790397603.524093.14610740462641179728.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:46:16 +0000
To: Mark Brown <broonie@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 18:39:58 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/468ec447a28e488f7c0996248d83734ff44ed974

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
