Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787511;
	b=xjAd1Rwzczj1Fl8Ul6s0pscNx/uXOXYZB5Zm97NjCZYFY+nmzpEqgMzq7UWUpa3del5C
	 k99mrDK9U+tgJod3z/CMZ4ArkPBkXYa3NEmM5ZMt5pbRybCbX9RRUD8zpczDEShBuM5Ib
	 9L3pqVeIWGLddMsFBhtbyrOL8FOO848cU3qM6ZCWQXcmEFc0cvUSUHYa4f8SMDZ9uqHPn
	 gCB0GHzHSS6Sv+leZ+ynUWePIxDw77FIfriRbbzNS3+v4CngoojrBOfifLYGw5pHxObf6
	 WJOQ1BL9kSb6w1bpJpLaFUjMetWqFE2nChLsmVQrLaiO+r9zvDAgt9vFb5u7VxKGJvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787511;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=jRagS0pPMqoINRNAUEDRM/YGlzEkaUmddxO5UnA+IDw=;
	b=bJVODfPkl9/63whNtN1fBx7VeTO9YjLQoPrwJtk0094E1PwcV73mxM2AYX4xCn/u7ldD
	 cj3Df9i2Qul4SJXOnLgcg3vvQVECrd9BFQrx8tjA1ETbvYO/yNeiuAq+G5yDisQkujafm
	 RCjrcZ6Pvm7966YP6P7K60VdjzRds8cDHq6CnZBscJoXRV9AXZOGZc8fdX55LO0k7SP+B
	 +08P/LRl9XSkv5wwQ+JFXCrlk7L93P4WIHU7quIL3jIfakm0riDLMSyvNZ/b+BtMAB31P
	 nw/IgxfjRaig2HUEqS1EeUn1jcRGTrqR0yUz0IG+XYpOyiXz6s+gzO4f8xLr58y7KsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igH8peUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3F2606A31A;
	Sun, 20 Dec 2026 17:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igH8peUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A781F000D9;
	Sun, 20 Dec 2026 17:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787511;
	bh=jRagS0pPMqoINRNAUEDRM/YGlzEkaUmddxO5UnA+IDw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=igH8peUAbmKzNxm21UpnKMrkSJIn38jg1dChOGrNr768HadCkAdf/TgCgkaqrWQHZ
	 ayaK8pJVXNerFN5LUJiEseS6yIv3RFPVsYay1FI9TXDs5jyih54IX24NIFbV2MRDFy
	 G/eZYgdtAuBBrdckfxxnvrcBA2KkGqB5QUJHzKOfFdEtL1/Zk/PdfqJLPWLepDMlgS
	 XYlA2MwHG4G8CHzg2nJLoD6xJoJ4/BbmQKq8p2TMqxCSWdVSCeoaYFib8xhR6f//0P
	 I3pBDzNdJmIVVLsgKNNHeN/6jGX5oIr3l5CEWEWK57DbngFbvBs8xaUce+bej4AH+v
	 WjAu/p8iYvsWQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FEDB3AA9434;
	Sun, 20 Dec 2026 17:25:11 +0000 (UTC)
Subject: Re: [GIT PULL] SPI fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220122900.E219839939DB@traversing.sirena.org.uk>
References: <20261220122900.E219839939DB@traversing.sirena.org.uk>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220122900.E219839939DB@traversing.sirena.org.uk>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc7
X-PR-Tracked-Commit-Id: 2b28314c89e8313efe515babcfa437dc804809bd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6c58cd2aeea3541b5ef5725224c77671cdc4ea1a
Message-Id: <179778751014.2870477.5825742506172254407.pr-tracker-bot@kernel.org>
Date: Sun, 20 Dec 2026 17:25:10 +0000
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

The pull request you sent on Sun, 20 Dec 2026 12:26:47 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6c58cd2aeea3541b5ef5725224c77671cdc4ea1a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
