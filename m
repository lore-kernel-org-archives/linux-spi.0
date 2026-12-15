Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347406;
	b=YiIFBtQ0ZMdOmW0qI4NqHlK5LA43hFjZcexBIKr8ASS2IMI+vqBCFS0oFBGhHvQ3SWy5
	 u4xC//yiRtwjOccOh7jZAHX4JH80LplBMJwQWNCS1c+7Pe/3sUKOYc1+61ZgQDnt3a0P3
	 zjIi/u/OchUipN9LVe85DHNnMgPFBlm5jePMOjEQjE9JGYA8mTugEWmBSlxxhz5IgGYNT
	 CiGmPyG3xipXTmBve96Fl5af6heIHNrH1oK5yJ0tpAQn20oGm0yiPypr/c4vvf7dw759I
	 3vkS2HcCB+wAO/1QXoEy9/d75AieC4qUz6iMB+9F05y8Cc2fTm1KbKwofXRr8t2LtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=LDESslES4BSUYAte7cAho+thNUg0WbnQUOToGsC/I9k=;
	b=yW0gTS7tpOHWLhr6CiNVkP/D9VqKqXubYNZAbFtwcCYrDJE9PB71z/AVrQ/ABaY988dj
	 tbFW1UXpvUCMhlIdRNOMUPdTPQu1petSkDvN1gf/f+OtWy/m4fW9r3xKEntqJg8M+nRGD
	 72G7yM9G5Mvp+5Xq2xzJaOULqudFvjhJAqnvudphWXrVHJyUsqYWTNXKmhKlKwt3qWXMR
	 eRLjEsc9r1HcJZjtCVE4h9KA5q3vsQic8pJtIIiiPSge97XBZroyLFoamXhDh744gMR8g
	 BbIBBwbN2vcrDVE2hbyB0Lr2zj6grN16iSBAmlw661RFF7Hi/is5NPOBl8EqjImet6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUqGRQ+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B845A606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 15:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUqGRQ+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482961F01564;
	Tue, 15 Dec 2026 15:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347406;
	bh=LDESslES4BSUYAte7cAho+thNUg0WbnQUOToGsC/I9k=;
	h=Subject:From:Date:To;
	b=LUqGRQ+q6nm3pHg1r435p8NqQ7t0u9Jc7wXdIVikzE4iTHo2OI3NqbwXVjc+uen5M
	 jEIJEVeaOhBLCgVDmOceP5JVW6aCU5uWafe+GjT6GNJ+bk31z8kHcUHqhMLqsTJ9lB
	 o6au4TBnR/e+Fl/I59yc/UInshUr/jXMumwVaNa+53YwEHPSwtomuq91dOWo57QjgZ
	 u/1qJQxAWijb+JO50vrkWqDUfByMeo4FFP3vXbPbQWZ1iSRtYixWfsUJyA41OPEp5O
	 IMfm5I3goZoMFydu9+YVbsHRx8J7T+GYpv/wAy5cc8SoimjZV72fTJ3tuOfbhakTIA
	 4iDvqWUJznU5w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F285391B0B3;
	Tue, 15 Dec 2026 15:10:06 +0000 (UTC)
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
 <179734740468.5660.16274410019229132100.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 15:10:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: bcm2835aux: Support LSB-first transfer mode
  Submitter: Kian Kasad <kian@kasad.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1241846/
  Lore link: https://lore.kernel.org/r/20261213103338.381649-1-kian@kasad.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


