Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130606;
	b=qcqx1CfUNzgTzaiLhMzyt0vnJQpleyomGIlIceGyFzHrXAqcvhstxiO1+UwQ4mUVg2GX
	 8ykhBs+LdSd9vrnqXSCgfHjksfOXsIxAq8FvZP1EVgCIdal2QX2+VyM7ElsZTA+XA7XSC
	 K/w33ebKHcwPVsLw/ajTT4cHGn3POICq53G46pDda7BGIy+bN650RfmcbqCD+9Nw/YmRm
	 0CVZQM9bGcGiU59HgBwz8J5qR/j4x9ISO41sjojqy83/eljhwe/WMP3frKeH1y+5zkrxy
	 81jFFbueGwUZDJ9bYBGDMvUaheb8Ev8dz5OAe6fIKBVdlSn5eQ5ay03yrZD+mCfbFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=C+ASLSLOAUnawbKK55IceXU6C8NFDzFFiaWQQjCXy14=;
	b=N/5cJW/WBbsVqLpe/49VJLWtkvD2khsG/AP3VJAoKufcmldpvWgNGxcuAC2/rdNJ7CxU
	 voxuGffe8KQ8zbQgGqqJxuVB+p94JKF0LVsVtPwDW8FC6ZGkUjlgofAsq6DLiFgy2nXJc
	 sikiNol6ATHqQzoWDJXI2auQkRPymH2XwYrVOw6kEQhH2G69In3K5Xlj+ho+b1L62kNTs
	 y+jVI1Mdm4c6K6e1Ih4Jn65Ph7aj0mHiZzoJOhTgT5lWcOy9OEz5Zp/w7RHl2W8nuSsIc
	 NDN1JcrNbmz+UOdj/YjzGDEBq6gQqbXoCb7vxRvtJlyKP7g/mG4OQxuF3R5AHOD+lkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQD2Q4Un;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E538606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 13:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQD2Q4Un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93261F0089A;
	Tue,  1 Dec 2026 13:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130605;
	bh=C+ASLSLOAUnawbKK55IceXU6C8NFDzFFiaWQQjCXy14=;
	h=Subject:From:Date:To;
	b=iQD2Q4UnAc5iKtKEYBmSlT9ocKSYuaUlT3s1BU8LHmfe2UUrwfkC3pa+E8Mun9+zK
	 leGz/dYCWITbw+CjWsbS9Ds/shpvylmfhYiUENB2IpmQ8Wv5kwZlNmYRdvtbLoiPrh
	 Zl6WP2G2gvJRnHFN2GjBkby9/pAXqa6jtxGFfQkYMwVByXPivnosrhBtZGAHoWanwc
	 no+auT4u/JRPx1G2SSo1Pdx/9vlsBL5EssZ/3aH+XT7S7xarWl54GHwceJFvMnsuj1
	 48W1W3cXAhzl0I4isxf4DWOfohQNhd4i/fuuqeiINYZuOA1vcw8PUEJw6ESOqakrhF
	 7OLK+5bT4Aeug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0EEB380821E;
	Tue,  1 Dec 2026 13:10:05 +0000 (UTC)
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
 <179613060433.266989.2855394398546545614.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 13:10:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: cadence-quadspi: Fail probe on reference reset deassertion error
  Submitter: Jiawen Liu <liu1298662399@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226007/
  Lore link: https://lore.kernel.org/r/179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com

Patch: spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access in PIO ISR
  Submitter: Anh Nguyen Hoang <anhnh.4work@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226235/
  Lore link: https://lore.kernel.org/r/20261129-kbug-l032-v1-1-1d8c3bde584e@gmail.com

Patch: spi: rzv2m-csi: Handle reset deassertion failure in probe
  Submitter: Jiawen Liu <liu1298662399@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226009/
  Lore link: https://lore.kernel.org/r/179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com

Patch: spi: cadence: Fail probe when reset deassertion fails
  Submitter: Jiawen Liu <liu1298662399@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226008/
  Lore link: https://lore.kernel.org/r/179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com


Total patches: 4

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


