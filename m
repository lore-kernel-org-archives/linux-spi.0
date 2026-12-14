Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268210;
	b=hyTvQnumo7gfAon0LohdYqPL6F/7MW5zDBQz3Jbe5zEWRTbgik5xY2R8CANCBjdDY/an
	 9hyhvFvB0ooyITxWEuTdsY32RYQntdtikSSWD9n4faZekGTKbZphIjgn+LDKeruotx16x
	 uRbNlmyBbLThUfbFzKqK44zc5HIW8Cv4Ly5MDRtSZLrBaXp7RSKSgR0vrJtInClYB8/FY
	 xYqppglJCV0h649lDTdGVoE5dxCgCxGFS8le/weOM42dIOq3OXZWHggDtokmBecZlCWzY
	 /g2U8Z5ajr+Vn3SFqiOVvmKTIdbWt592dPdecEMIyopWb3WdGZbM4nhqNw8Z8tt59ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=zei7IBpc5HUH7dar6ILqHJb73IbbuU/2cFTCWxyEYzg=;
	b=Cy3EyRgyfDjVFw9oCeX9dD1goOALrrOWbRyVnQimYGuNV7sKfV0+Q2kZ5LqHcdvmdZDF
	 V800UFIMpJfoe1qkrunBmHQ/+tfEJLW84+oaJ/q2asa3psEpl50odcA0YkjruSW75Anza
	 h/vtW0NXuIkXvJoB4V24Zsf0MpanDws7Ld5U6TfZYLv/VsGolMjyfYtLWt+wxkzHNCY/p
	 Z5FMpnFkp0GpRJsNu+2JCqSjHUTvkxDQJcmVl8QZtEW5kBQCNVW4pMb/lSwlQsAWfFREY
	 Zp6GqqZeN6mzgSiP6hRvvFqA4lh3fXuEGfJJ/yOoLrsVx3U5dN1MCP+mlrvMQNMOE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR8N9jKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7080606A31D
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 17:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR8N9jKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475C81F00936;
	Mon, 14 Dec 2026 17:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268210;
	bh=zei7IBpc5HUH7dar6ILqHJb73IbbuU/2cFTCWxyEYzg=;
	h=Subject:From:Date:To;
	b=LR8N9jKOepm8c7yYAP9Pt6ksJaPxxz3+3NQ3nhq2AMamx+fG5lrbN6gNCmb47NV6b
	 5umX1fMI5uDbb8C/Jcq/78HLkoFffKHwlSFtVJzf3PajW9pFx4zGFtTVbehzNyd7/4
	 SQGW6p2uDYWKbgH9UAzMbqLCgnzqlbauFGSUyPdupohWPyCz6++AzpJstMeaO8acil
	 TSnkIhGqMEaWRXI5MN6BiOqUTyo0h+5jSvQot7dPHhxCdW+BR3pjkFsFa3Ypqm7KDE
	 953sLBS5LlRfwdPuawR3RTM3LgVEtt+/JZeeLcIi2il1nZviAvcL15xfH4xygOGxGc
	 4MeFKVmswSzRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 394B138068C5;
	Mon, 14 Dec 2026 17:10:10 +0000 (UTC)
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
 <179726820897.3059706.17562054669276890956.git-patchwork-summary@kernel.org>
Date: Mon, 14 Dec 2026 17:10:08 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: cadence-xspi: Add support for panic mem writes
  Submitter: Paul Cercueil <paul.cercueil@bootlin.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237328/
  Lore link: https://lore.kernel.org/r/20261209172426.209444-1-paul.cercueil@bootlin.com
    Patches: [v7,1/6] spi: cadence-xspi: Clear IRQ status flags before each transfer
             [v7,2/6] spi: cadence-xspi: Switch back to cdns_xspi_set_interrupts()
             [v7,3/6] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
             [v7,4/6] spi: cadence-xspi: Set bus width flags on device setup
             [v7,5/6] spi: cadence-xspi: Add irq-less support
             [v7,6/6] spi: cadence-xspi: Add support for panic writes


Total patches: 6

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


