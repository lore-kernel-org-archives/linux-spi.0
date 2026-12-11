Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032405;
	b=H0lC15HZPlwD3P17Yh2+inwSaa/ceFiU69HLfogEKZ2i2ye6UgJAGhHlbsxpZvLO6DXH
	 or50s1pP8TofheUrVa29ER2VimwR3hLBQs5O7a1lX1fDQS6yXOrZ2L1+R7CxDre+czdO1
	 i2H2OjdpzEj1/duCNvZO2CXY96l41iJDwZaXqur5qMbtlNMsMFRhWnPhfuz0j1tNNWL0U
	 dD27SUADVTFNK+wNYhhZ8sZMLPRdlS840MGpCThT2yMx+y1GbwKyXbd+y+COZ84Lq0Xke
	 fPnVkCFFOpfAal7HvvIaR76kd67Lun6Cw7R1zAmD6mhJLw24ZTYu9pND9wOoHnIA/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032405;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=78LLffIarxM/NUhpQtBTggLXItxel/0ookRVhOn63VM=;
	b=mqmJhilkGBF2Pfy9c4vim21wizj0Ncc48qBgL5jOuaB3tQNgPAA6VgTSxckmiLCb0J+i
	 PTB8mLtrhdI///+Gwco5C+Rxm0YMewq8lXhW5RcJRiVux0CaG1RIqAejO9Z1NbwpKIuix
	 Hc7tFmav+7UQBdrAeysO6mJ5xL5vfWUUUeRfHT0E4u0rYhhL7QSvOlRnkYXrEL/81eJHt
	 SHdrG/3JvoyNYEmmZoZB+LFHxA8yhKqDt+P+jEN49PoK1/WYtfRNKoZoKLUxxx+NIQfvM
	 4NyFqxEVC9eoiyvBZuNAp84w6ZDqI4E4YX170PJ056xaUoSONXxt5zNe+zAO7OrEIgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrLVKaXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF23606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrLVKaXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822681F01562;
	Fri, 11 Dec 2026 23:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032405;
	bh=78LLffIarxM/NUhpQtBTggLXItxel/0ookRVhOn63VM=;
	h=Subject:From:Date:To;
	b=mrLVKaXmMwMPeYV8x7BefZZTtnyysj+NSflzJ0IbwmRj5Ddlitnrw2ykMcYhsBkLM
	 6U10aSYihf4CLWonesuQhEHwPqjJGXAzgyMHIEseEiRqf+pPaaqHYKfIrrLIW/ahUi
	 5/E6qhelF1JYj/PGU8Bx6Zz+10kOUsR4z8Pq6Du1XiIioxsliuQbUqm4c3F8nnPSPM
	 HMMlYwiOpjzGDM+FN8YQaiCtD4LP6UJ+vjkD5M3c7QTvLF72P8liXJp325/ovSSX3g
	 qs9GGBq5+FUbvbHHbj/muUT2ypDAMmjLXHTvkQcJi9mlgc6I1D5FLdKXwOhAJmQ+E5
	 rcKjAD3hvk20w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C3E53808236;
	Fri, 11 Dec 2026 23:40:05 +0000 (UTC)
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
 <179703240385.1017764.18208510336274686014.git-patchwork-summary@kernel.org>
Date: Fri, 11 Dec 2026 23:40:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: [v5] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller
  Submitter: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1238560/
  Lore link: https://lore.kernel.org/r/20261210140802.2406921-1-amit.kumar-mahapatra@amd.com

Patch: spi: bcm-qspi: initialize completions and dev_ids before requesting IRQs
  Submitter: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1239658/
  Lore link: https://lore.kernel.org/r/20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn

Patch: spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P
  Submitter: Yadu M G <yadu.mg@oss.qualcomm.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1239880/
  Lore link: https://lore.kernel.org/r/73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


