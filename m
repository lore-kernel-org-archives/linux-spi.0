Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817006;
	b=G7OBXpftq+WOkxRFk93lLvKrEMfTbe8D9R83bgCDctJvuv15X6ejvZMy1mWFEuQV+hj8
	 8F7j2WLLniimh9jHfC7EnxTLnT9hGL6BGS8eIaiOhZzERJ9idGs8gb8H5JKy3st4WYZTQ
	 zNak0/VX8DEYpZ0t6MqDA9Hb7egawtu9w5IXTCrMcxiRmccPQQy1FHrjaZc70Vf6HqICx
	 I+9TcC9W0tHs+AaiLmG1rkDFJUH095DnBet4kkfp4AIAsvh78bAL5lrSav5cvVqlOIPXp
	 LlxqKmMmqaqTAokdvliHWqgW8LeDrYvpSK40gOxQqcQIpxXq0N4Ui4kWBLTaq7hBugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=blOl+T7f/rjLQE85PWOsl87YnR8WJdHfciyVajXrvjE=;
	b=Gf/96K712sI7U0fIKMVWx2Bz7CDbgYQhhp8Y2Ggmb8eH9R//sLje5QyGKNKEicbqEJJQ
	 iG8lC5azh/IjF3pOd0eNJUK0hlOIrflskDk1z5m8vluoQBYfQBXbHwejmorRX/yAGaUvZ
	 0ubZEQfjJeDF8sT4J+llqKfpwI7sRqkILCTtcOFIdKcQzIq1ld32bHbDQIZ4+KLg+nwVy
	 HqhgSDFLYszwbl8yM48xSfcakS4yIaimY5Z4yF6/nm6NTfkB0woAkESK1qMRC4yvSaWbP
	 rC4FEws8atxkRP7t46Hl16qz+CguU04KL/Qme8nhmZH9G0beWxy9e/Zfe4OQo+vNB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8MYjas2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CBF606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 11:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8MYjas2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19CE1F00936;
	Wed,  9 Dec 2026 11:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817005;
	bh=blOl+T7f/rjLQE85PWOsl87YnR8WJdHfciyVajXrvjE=;
	h=Subject:From:Date:To;
	b=C8MYjas2FKmz2aanaRxd0tSU5dkFDUzvQHB85vI8vnYxGLW5ALOLOkV6FW9vE+Dji
	 fN+LNAOhOnVJ4H/1JoCd8NxP4QkBCaEM/mdaO+bv4aOWqzEZ+Hk1AEUBNBEKTWDk8W
	 LIvDBH+xGwJQ+WKeRmzPrhUYklt/AOmhjZYUWCiVn1FABi/1PL5fnq2KeLD3L7M/18
	 mQC3hv2HIWIZaHKbdqJ3MlsIGZjtI9DMSyV6C8gNrFklaWDxiV5CrADkPFt/G0LKtY
	 eBVxGGMkigGs71qGqZvcQRUgqPHMGOfl4TFpwQyI9l7mkh+cUDuTuzESm6OGXpNqoG
	 odv4myVSrZ+hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992EF3808236;
	Wed,  9 Dec 2026 11:50:05 +0000 (UTC)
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
 <179681700408.1831016.2163342404321265635.git-patchwork-summary@kernel.org>
Date: Wed, 09 Dec 2026 11:50:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: qup: Decide HS mode from the rate set
  Submitter: Fabricio Akio <fabricioakio@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1231334/
  Lore link: https://lore.kernel.org/r/20261203-spi-qup-hs-rate-v1-1-7beeb89dbcfd@gmail.com

Patch: spi: dln2: validate frame sizes reported by device
  Submitter: Zhiqi Zhang <zhiqizhangg@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1222961/
  Lore link: https://lore.kernel.org/r/20261126062728.82734-1-zhiqizhangg@gmail.com


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


