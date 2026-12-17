Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516605;
	b=oFe6SQWlgyPUEKFJaVgS0ErfkxNWDlh3PggqS2+aKmdLPpJhD6/wVkL9PpXirAmK8Lzw
	 HzjLoSAPR4WGdNEwCNkH46uazOaH5nrXNlFLdyGm0Tcr/XuNcd+LJEoz8iDPgkERtcMgw
	 ArGz2j48yYoIIhxnuO65YjWSj7GC1xNZYpBeAsDX2y/SqRFLwk5cwIluY03C+/7lPw5mO
	 BBo+gaj8L5EFJy2Tik7DLWwEFT6k28XjTRUo3M7uK7WEALCenH2t7FamEwaFrC6TkdIzr
	 Onm4w/lXDGJ7SAqxp/e6lVvbY1SHiG4j93tnlGxP/InHtvTAmVlAKPVTyr9lyoFlf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=3pnlGPY9DlmCaIN0PLK3Sv+kYiN1rRfIlhmBl5Eiux0=;
	b=yK0ILTqOeDii18UKgMUhJgQgSNTc/L5221o/Q89G7GvaTRyg2UuPN2YLP6QT+IOdrXsv
	 SKDYr7uIVOmLmJPtzHdo1i+4WK9Bp+B3ZwFSn4IoPIeuAE+4CjxR3jj0pbiabVb4CmW9i
	 dBGIrI1n8qMWZdF32VSNWei9eludEAC8EwQkmrhbNygDzZiYAZ6Gmx2tgMZeSBPsiLDaf
	 eFW77fqGaABPNwg2Lh6ZSmK1VluB+U1PMqzLqXBVYtPsCmH50kwnmOmAa+/aGz+IfDNcb
	 d9Ut7BiwQA+8q39xFWXiaHzwCpQcU81W7WxfshQKrKPqpVQQhT86Tr717gQMgWXSUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ7y2Ugy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6415606A31D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ7y2Ugy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480681F00936;
	Thu, 17 Dec 2026 14:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516605;
	bh=3pnlGPY9DlmCaIN0PLK3Sv+kYiN1rRfIlhmBl5Eiux0=;
	h=Subject:From:Date:To;
	b=UQ7y2Ugy7HLtZb0IKzHhPZA54hwTCsP+Yp6Q3Fi/F2LgyC0aP0zJAErZFcQzOcDpU
	 B5INkqAzTfPGxl4VKoOfRENFM9RQDVZNrdUOYq6Q3UyS4sO5M3ggZV+xhAHIAWXfh0
	 gvw8CsRa9M4aVpxt0u6rpcPaGwZt36cftkIXpAxqWhBbUkRi7/olNmh/u37eGvv4YD
	 M3gG3L20pNkTS2Zff7Ld/rXo7cseuvlztrWFmWyZkqQxXBzp8+ENfmKqkbm5/pGpzK
	 5Jtb13SY8oJ5GH5r1mbHrRFQTUWCAZvYGsNYcqi5TGGCv05RChuZAWr5+2D3ZCcT40
	 ylvpuN8qV5BOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 178063811941;
	Thu, 17 Dec 2026 14:10:05 +0000 (UTC)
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
 <179751660362.2432503.11429127568197014765.git-patchwork-summary@kernel.org>
Date: Thu, 17 Dec 2026 14:10:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: Do not take board_lock under add_lock in spi_unregister_controller()
  Submitter: Sasha Levin <sashal@kernel.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1245677/
  Lore link: https://lore.kernel.org/r/20261216155357.896713-1-sashal@kernel.org


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


