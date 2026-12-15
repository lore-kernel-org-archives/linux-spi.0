Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334205;
	b=3T9DcEPhRUoesHOCk2gJgcC1NnpiA2w3t1AulUIxJJkP0SR7LjnWUCb+bygfAtUYwYHj
	 GOVHLFvmyBEF02DwWJiTLX04JPc0+R0SSjIlzhz1wUlzNAJBsLhpAp7xhanXGX53rhzTE
	 9XoO0nt8+Wb4vSYyU+w85Q7F6RAQOIw2Eu52lVDlP7Y/gbsIQETpEHQTXQJqcMK5XiNSz
	 Ni+v3JNe+t+BU2CSxx3wfu+gU0wq3DGf1T2tsvQdqDofSUVBTdIG8A3CSdcjH5PheRgkt
	 U1ne4a8ioi6gsp04LgUFBzbZZmzBuUDogTGIYrsgPF4yVDI+LlPdaXXRDqzn2evreFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=+YNAMmAztPaMdIDDKRW3/ibyOgBGVPQDzxS6P7DcElM=;
	b=e8zzZsW/vdqos3+Has8tJfyWaLXyC8zrMJMyJsxyf8oC2Qb23d9Eaynqi8h++oGiWDpu
	 IQRXPq200lDWjvEQIOpVael+SG8E95jGsjRcgoM0JRZ3Gx9LnGHF9D0YfJEG1OkJWHxk6
	 8iE/QiXv6BhRfXYasdpkLFKp2CXxQo9ANtw7qxgEvs4cdlDrhaPPEn8ELiDYFFR2BY90s
	 jkJooWgkFdJllZGIA8015GoE1IItu5p+b8rwozUFOHFpela+VF74Kjy/VpG0LbqT+r9jF
	 N9PQfnZpYpKxd5Kw/1oPwXFMWh3X/lFd/WSs3bLs2OCK1HhsKnKqMZ0qO0po2stTzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B83FJeyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFB7606A324
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 11:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B83FJeyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495981F01565;
	Tue, 15 Dec 2026 11:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334205;
	bh=+YNAMmAztPaMdIDDKRW3/ibyOgBGVPQDzxS6P7DcElM=;
	h=Subject:From:Date:To;
	b=B83FJeylcclSCqxPuEOriUTjTcvTa1InCtSabOBjicvtTNsptBUFkogaVL+5Qbnkq
	 1KHQQ2oeKqpUZg65EINZPruO49F2pW9w+IayhHE0ayW6DKL33qCBr6RTWYzvR6zJVX
	 C3k02zLUVMa3M1M5kcy3clX/3VDzUlJ8D891BDq4iOWpJY+MqmRVXWbx7gt1y4jVcC
	 /CdtleekbhZ2ND8oBgqJEuXRiC5vMarhJ383GxBqekW2dUISa8btcyhZX1qP6Glqm2
	 4OLZ8/8n8M5C94/Sc4M5O/sNP3y7wkfjxvN50BGOXK1Z0y/UASVwj+bcqv/1jLji9d
	 L0t5+XmAyU0iQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F0B9391B070;
	Tue, 15 Dec 2026 11:30:05 +0000 (UTC)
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
 <179733420382.4058946.12200318167048446231.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 11:30:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
  Submitter: Yiwei Lin <s921975628@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1234721/
  Lore link: https://lore.kernel.org/r/20261207172003.59613-1-s921975628@gmail.com

Series: spi: Fix and simplify runtime PM resume error handling
  Submitter: Yiwei Lin <s921975628@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237065/
  Lore link: https://lore.kernel.org/r/20261209134249.28957-1-s921975628@gmail.com
    Patches: [1/3] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


