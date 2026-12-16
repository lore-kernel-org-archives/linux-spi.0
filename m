Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433805;
	b=EZjtfCfsCvHyL0XkQlkkLSy2tS6G6mE6gPxyx5+aNqxf3YhDUomqA9ho2Sh7fJBsN35/
	 SZbnsJv2BYr+b02aDbCaw02BQAq8bnNA6KTT0+g+BaOBqeKSdMyhnjPKwalYqvBK36J5d
	 JVXZHoio5andVtaAdzkz89Qm/iBIYeGxoV6EKpb2FKGC1UFPS/oaOE+zsLMYNE2DXo85F
	 yJOJ3SWirBKs0HsZTRmI9V9/ZOr6y1566kfH9zRMGVVjMY/ZOFnCdkir94LPrnS22GNM4
	 gY5c1BFP207U9xUxoGlbMDtUAyBkzJoKNXD9WxKcAzJZzUuwkCzIU1cR16mCTzH9p7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=sGF2L9yP1CDRkEmfMxGQcmanr170ktpXMBXQk61tQoU=;
	b=cV1HZmZRMYWp+ihPb3Pb7qW4FxxfRcYv8gIAihC0BNsj6tOWBN9OPTEQrgq1SaX50/kn
	 D+Tw9+O6DUjSyl5gALOMjtNBkqbTZD4AUCSWm92yMoN5jk7MpPAIf6Ehfz/vNwlHzTeKT
	 E3/JD17itNA8eQkLiGaFZTbxpSpHFuc3kd5FdnGVR3P1Q/s0G43215zi8G5s088hiyuY3
	 5/L2fGC06uG9u7FCyR1gQzHGl3yQndohRJNbvSmpu2ZO1uHVtBThqAs2vU8UnF9v3Fp9v
	 1iHfOix09evRwpGPV6N80QWZmhBrN+HNh09AX/ujNDEfzjJ34MmKmYbyMh3LbWZdW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5kGznk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4166606A324
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5kGznk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1E51F00936;
	Wed, 16 Dec 2026 15:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433805;
	bh=sGF2L9yP1CDRkEmfMxGQcmanr170ktpXMBXQk61tQoU=;
	h=Subject:From:Date:To;
	b=F5kGznk0k50D4IrFLpeas2fdXf+QLcbs3vUR2F5NsXedw4d79TN00opf9c37P7HlF
	 ifNXvt/2OgNcrULZJm263jRXYR4gJHrfm2+7kc8RZRV/NRpJgfIyElpp5wEavOyZuc
	 ZJ/RTBokO7U5VGb4+06s+OdhsVBTzfYcoz5RKYgX3ZMXA//Hfq5xkZgQCRQt8PuDN8
	 6k/7BndN7U2a2/zB8VRG+SneCFxD6os4y4MEScZjeriwOKQKaooKtIHNVBUMzQ3PAj
	 QetX+qPrMi5+Qt5xIIvatGZ1pmGM4mjngiek+gEyhph8i6KuMpwV5YtyD/HJX6NLV0
	 QSkjK3JZCrcaw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5BF7B3808236;
	Wed, 16 Dec 2026 15:10:05 +0000 (UTC)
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
 <179743380417.1225651.6850005351071045776.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 15:10:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: [v3] spi: cadence-quadspi: Stop controller on shutdown
  Submitter: Srikanth Boyapally <srikanth.boyapally@amd.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1245176/
  Lore link: https://lore.kernel.org/r/20261216-ospi_shutdown_v3-v3-1-20300d90c66b@amd.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


