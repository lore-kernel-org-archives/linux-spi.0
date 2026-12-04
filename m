Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414299;
	b=dZQaYyvjK5qUI4S6nDAeTJq/66leYPlzZ76hN3yNQYJLYVmAYHy4x5Gc5Bq8dhEbndzs
	 LqonUVizEd19AjKAe7GfklLAMI/HAqCAHKlQkYRthqcK2ZIth7xaJH1Qd5UpBc3sVtsE8
	 h5awo3poWDzJXpi6UrssO+2haPMQBTe2bwHIk+BPLLwqSwTBUlVP1nq5w1jhz2+3mZ0ar
	 oJ3WB35rL7pLIF4neoqHJpvdxTjVh7dlenvQukvKuXeeGD4kX7hFf35fdk0/ywSAhr8Df
	 xfbdUqkNiC9IXFmFS/GmOm10wv2qnWblnh01NuIcqdxvAmVIFXTJ+9djO1fi/HDkgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414299;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=J94LE8VPPudqv1CEyyRQfXxh57j80OxIFpVaoBBDg/g=;
	b=NInJAJL9evCZBr1UK7b+ZZT/3diZIe5QcK4YyZh1ABm/KRfH7NDkSZMmCIN+LA3vX/yd
	 C5Poh86TEUyzQUPGKCIashGEa7z7osh9hH9wrOTlA4RUrttof7jZjNv5jFSxOZMJgj2Kb
	 94R/61wwn153Rewep4s0boZGeIM4SAOeLvkEiI+dyo4H/7IJVTZtNuF5tavjb9QZgEisg
	 etfEQ4t6ZEKyKYT2UqWPklfnS4amYhOFB2sPL2ZQzNdotAGV3iWSEkeCcwot7iwhRUvsL
	 1qbHYPyfbsMzvyTDTABErtAcmOxmDTl3GiWsqDtVbgBR2PhUU4eLS88zJLZihb398mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDHajRFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B6B606A32D
	for <linux-spi@vger.kernel.org>; Fri,  4 Dec 2026 19:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDHajRFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80F11F0093B;
	Fri,  4 Dec 2026 19:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414299;
	bh=J94LE8VPPudqv1CEyyRQfXxh57j80OxIFpVaoBBDg/g=;
	h=Subject:From:Date:To;
	b=oDHajRFTPYuiMsWR0K8/BNO4/Uz31D2xN4bz3rOG3PNJJrjVJB1F+MDB1aKVacw0K
	 ym02y+U67fRIpecfyvA+el++RuhA0TuwHAyR2ORNSc1kKYefeyBYprabyj3G14sdSC
	 qa/edjtKjZdmJAfWVf4i/1oa9NwcHJJh+KaT82hiiJilRqJfpFJZy8qAfvFrIYP2nL
	 l9Mp3aokfpLJ73yBJqrpUKR3cgOdXpETv8B6MaYjcvm4+nnV12GRQSlTNEUCQECn9t
	 2qDuDaRkRA3syskMZQo5w7tQchCLy9sf0UXqmiXzQrL7I9MjLj9+65yqofR2qsLiVy
	 SVJ6TKAIhzwtA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9909A3808236;
	Fri,  4 Dec 2026 19:58:19 +0000 (UTC)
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
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179641429811.1857166.18352956656294600343.git-patchwork-housekeeping@kernel.org>
Date: Fri, 04 Dec 2026 19:58:18 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: airoha: add AN7589 support (2026-12-04T18:58:22)
  Superseding: [v1] spi: airoha: add AN7589 support (2026-12-02T18:07:35):
    [1/2] dt-bindings: spi: airoha: add AN7589
    [2/2] spi: airoha: add support for AN7589

Checked 269 series in 2.80 seconds.
This project currently has 17351 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

