Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850607;
	b=YaG76oRk5dbjhZlDlpGqms9zocImOOoT91ngfb1i+hpPVF31ZBpmXa9ZYWt1PNN1cB8h
	 pM7Y4tHzKSaKEGeO9G+GlJW4AT89CfLI5XrGD4z8u+0cgAkUbFa8kP1B0reQMGYUXFaJv
	 Uhc6OLFc4y4Fu1KwLOY+yR/J5n6zI6yVSveha2nsdExBYB5G+uPfDfkp3qeSip58c9bIQ
	 YxePpWiCAxNlS436zUYGjmqjmpd4KH7ULVCiV45gzS/t19j0IffW0+oGy49j9nT4TmAXM
	 7J2X/JQf8CIo9lrS5KlTciXGndcyq//VFr7P9gHELOAxSP+Ky1l8AcZb1x/zi+HLX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=wECFIy7S8nGgZAlaWxRdVxG+yJxqmPPSGW3fVBiXGK0=;
	b=edtHyS7iVwB/OU5Ua9NJFD6KsFxdMLrd37YMJ75MOTK2N00YzFaSNZaJktBS2xjdwo5J
	 7qz2b08mzsTk6V3JrGhSEABVyccaVHsub5bzzf4YkSSpLBTO9TEzlfbKX5N1g66f7a+GL
	 kKZoI3YPJ/iQTxurrMdseiA1KznwZX7WvwsNWb0/b2+dxtbyyHTh7CLy9PbWHYJ116uUj
	 1ZSjvf+bYD3Y0BmEstGAoxz2S4xE14Ew/dM0Oi1WvAddI5BdDSimgziJV5uCnEvm3gvKB
	 fltwjFY9uPB/ANTHtf3KdqHyFCuV+M5YZhPTOPJ5KoloQZ4Q9tUSWEnoQaOWkwdBt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9IBa79C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C346606A31A
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 21:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9IBa79C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54411F0092B;
	Wed,  9 Dec 2026 21:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850606;
	bh=wECFIy7S8nGgZAlaWxRdVxG+yJxqmPPSGW3fVBiXGK0=;
	h=Subject:From:Date:To;
	b=l9IBa79C5aIn2yVSwXRRq81Ux8BVUpzW8bswaXmP0tHGXsabWb9C1tnpyHBf/m127
	 KJAyGcprwJ7LapdwuLptgPRswxBNcLrmD1fvP8/mUyS4iatZ/CJjLSXlTUPHLCnKtL
	 hiVoN5t4Ptf1khZiz8xm4jOCklFfzDw50glepEY1EkgBjA0zWtC+Nk1GltrhEszOX+
	 681jkJ0gKGLzJxVfk7wNepcQkVqbKuvqHUbcJ+8i5lU0ueKVobwflsDsJmVQ7dE3FP
	 5K453dTkqcwKMOGV9dkxCzVUZDyWe60e3tun13jn+ZE6J9XRxEz8qL4MFJIH0v29rt
	 Q8R9h9GiUNqKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 99A7B3809A8E;
	Wed,  9 Dec 2026 21:10:06 +0000 (UTC)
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
 <179685060522.2630531.11957065041377379529.git-patchwork-summary@kernel.org>
Date: Wed, 09 Dec 2026 21:10:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: airoha: rename the upper DMA address register
  Submitter: John Crispin <john@phrozen.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1236083/
  Lore link: https://lore.kernel.org/r/20261208172315.714522-1-john@phrozen.org


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


