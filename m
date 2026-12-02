Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201902;
	b=niZIrHPrdyD7Hb2S8jivXsY0Pcd5jHWthFoW7W2V1HM0Q+yx71SqLkXxxVeJlIsXgG0e
	 2+qHhRCBPLBhiufmj5WU8a8FhzuOGfIuzBUzvOud0QwZDaP6HXSNYn6vIeB9F04182HXE
	 8iND0MWCZZT6l282cvIoN7BvNU+3bZzlCpouEVGaAWBg4W8Kcz7PDgRqBWIXOHugwqd6F
	 n618aEqVj7c6TBcuwcrbXPAzRN+6VgiRgiGj3/GvWZ822QqzrPWg/Ulu515A34lEj9J7N
	 8ylrDXSE2cNJgQBhR0A3ZgWEkbwb91ALxkTuVsgs5+BpQ1xdwju6r7k5Y5X+Od5m7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201902;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=KVX4sWwslFBY0VmBv8rTq+HtewYl86GMEVzAd6xCqRU=;
	b=ZsXu7sqARKG0MCVd/wXP7h1/RiRe+0EdIo8P83UjrGu3x5VHpqQg55uWHFlGWmvW/anI
	 iaPP6ZqC0QDw+WY9ouwuJf1t6ih7d7rUZ50qi9/6KcHm2hm6wn0GPVWX3KVczseiM01jd
	 uaYDpeREAakNM/9yZs6etx0H5jRKrL2daa1im3b6rA1ZCCZLQ8PlGpGL1vF0vMtiroAg1
	 1v3a+EImQO81UI/MqsMHJ0cUiq9463gYQ8lXqM5NHI125plNQAOZ/nDYZD8lmmhxszo1b
	 mkR0RCt2kSRTyR8dAsyQ5ULGBaal0y77rLR6+VGcJ3J8vht0uGWqXHXOkrqm+MLYXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FycWVl/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA28606A333
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 08:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FycWVl/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA6A1F000C1;
	Wed,  2 Dec 2026 08:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201901;
	bh=KVX4sWwslFBY0VmBv8rTq+HtewYl86GMEVzAd6xCqRU=;
	h=Subject:From:Date:To;
	b=FycWVl/Pkdw9rfO9impvQWIdYvjcN1pyIbG7Rom2FsBP4PS7eX4xLA/+WOn6FWaAz
	 mWyZT6D1Mg7ZixDkTmpU6u9C60Mid9tK+mVJO4Gi7oxFQifX0Avej3crXFDSWAMQAT
	 us3YwTJE30bfDmc0+5VUTVWk4+H37Jmox1GKPaSKKvCwc/xF80VeI2kMvvIAp/Gdgk
	 1Jnlilur/AKrZOTb1OzMbOwQMHIyc7IR2A9s3AZH0OtsQfBGC6Fx9nOmt67VROKQUX
	 yCuGh1qPcF1WNJtL9Fhk0W3DkUo47hJXNVsu32hazAwCvzbcYr/4+RgeCuOZGBUM1k
	 0Mbs5SYlQ2/WA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718853808235;
	Wed,  2 Dec 2026 08:58:21 +0000 (UTC)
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
 <179620190005.1290803.6643380128618845723.git-patchwork-housekeeping@kernel.org>
Date: Wed, 02 Dec 2026 08:58:20 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v1] spi: Fix controller reference leak in acpi_spi_device_alloc() (2026-12-02T08:31:52)
  Superseding: [v1] spi: Fix controller reference leak in acpi_spi_device_alloc() (2026-10-12T01:43:49):
    spi: Fix controller reference leak in acpi_spi_device_alloc()

Checked 267 series in 2.74 seconds.
This project currently has 17325 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

