Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155007;
	b=unlflXq0pzFaeoqTjBEAiTvBt/XhU94By2RDKbzOfAWecTgjAFJMxjH70bIonSCv2VNE
	 feNu1XTndTMKEMd2SNfShke53kCYmfr+L6362VXwlhzkn7c1PwDLm7Ff9m94eyBNeho9E
	 Fi8Z+XJAIakbqVPrxFlEBOj7d61Re49AvHHbtPdjWEyibkpi2MpAwqX9T1Hhesw7gbyP1
	 4C5euS1upjUJz09BZBC5PXrBM7EZSKXff0OmL0jJDyuHD6fBYAYKRVFB3cWYnvfniFAhU
	 FjLSRCDwcrMw8fQYMT5ju4ezHbDZe/jxM9GPDKetEQbBAovzAkF8RguWd7v37XIAc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=IVFcWfIJNYsCNnoG/NsJNXa7zJOyph1tSAr2BW5Ehf0=;
	b=jEQdIzU3OCvFOrOw4/UqRhlXztZuO/uxYaVgkw8149FOe4RNqOilAOYdrR/ANZ39Xq5w
	 RUIpPEhlypLw8fpPwoog8x5K7srAYps3NtCcY5a9PVBSu4fC1x877xZkGM2DX/CnW5Y0T
	 +Zo09o3GLH/lGn9f1mhJM8Yv4Jt5+e832ciIW3cnHk+Zja6DTKqHs8c5GVwJ467APJEli
	 SazZ10AHpy0L+OVTpa1iBjl+VdOgvKDcQp2sdDtSCWS8cl9wqHcnCkNnpa87gtzpiKRJT
	 H0rAwRTqp8fUlnyo6E3f8udzyWAAvyUCpMSpPX0wdVTfVY935V2d4VbjLvEXBx58gcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3OeXYZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78950606A31F
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 23:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3OeXYZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CD81F000D9;
	Thu, 24 Dec 2026 23:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155007;
	bh=IVFcWfIJNYsCNnoG/NsJNXa7zJOyph1tSAr2BW5Ehf0=;
	h=Subject:From:Date:To;
	b=j3OeXYZjX0RIV1DFynu9ZhgIWqCtTVmcKZUiC0a6qA5NDyxLN9+vRAO7bOIZ6zvXU
	 RlFlZ1sLqBA3Bgw8TmHHex6xh7BTv9clNCoqeF8S1tUe5e31A9AvmuF3Ykt2frV8AH
	 eD9dKnKxcVVkedc95e1Ss14O2PzX5ry5+iba4Z9Ez+tF73F/aokm03LRcV7XvyLpie
	 6LGi9d7AEFNSEjqwUr8sm1KR4xMRSFlTWcSZ9bpojBB+n4S3al/G7AuqSKvMJ1uEJg
	 6tyWzjBqffTbe5uJmf3t2GQApVAYBMFJWXkdWKf6lPyJaUF1jr41qe6aahNVG3Ra7z
	 f1JDTbsXnQTmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3F2443808215;
	Thu, 24 Dec 2026 23:30:07 +0000 (UTC)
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
 <179815500575.196218.11157855662136902971.git-patchwork-summary@kernel.org>
Date: Thu, 24 Dec 2026 23:30:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: rockchip: Preset mode polarity before asserting chip select
  Submitter: Wendi Mao <maowendi230@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1252244/
  Lore link: https://lore.kernel.org/r/20261223120116.607-1-maowendi230@gmail.com
    Patches: [1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
             [2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers

Series: spi: oc-tiny: Fix mode/CS ordering and drop shared setup state
  Submitter: Wendi Mao <maowendi230@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1252096/
  Lore link: https://lore.kernel.org/r/20261223083256.1807-1-maowendi230@gmail.com
    Patches: [1/2] spi: oc-tiny: Set SPI mode in prepare_message before asserting CS
             [2/2] spi: oc-tiny: Compute baud divider per transfer instead of caching in setup

Series: spi: msc313-qspi: Fixes for the FSP and the window
  Submitter: Angelo Compagnucci <angelo.compagnucci@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1245162/
  Lore link: https://lore.kernel.org/r/20261216090503.1033030-1-angelo.compagnucci@gmail.com
    Patches: [1/4] spi: msc313-qspi: Stop the FSP command on timeout
             [2/4] spi: msc313-qspi: Read back the window setup before using the window
             [3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
             [4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h

Patch: spi: dw: wire up debugfs regset device for runtime PM
  Submitter: Kuen-Han Tsai <khtsai@google.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1253065/
  Lore link: https://lore.kernel.org/r/20261224-b4-spi-dw-debugfs-pm-v1-1-6f4241676750@google.com


Total patches: 9

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


