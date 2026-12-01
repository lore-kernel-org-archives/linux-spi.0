Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124606;
	b=IMJNjIDWcpnUhDGcQ0unZNe0E5f6MY2MAc5wyIVSmcTBakIpFCsOgLaBMRNmbBMSWHCk
	 D87JMWFr16jPF1J/fhfqp+6If0jWnsKpIWop5N/mCEfjPuV+SM4PQuu4JpDdLKFLiLev/
	 x/ijj4AvkdH+r9BysK9qB8uwcifRoy/x6VqZMeiWtkWfv6O2coB4ism992H7tznrpfuzP
	 cF+bvETUFgW1al0DvgnlnRyQAo7OyTtwjnEgFbzld9iN4RvSOZR5uyYmB9HFZnl1koMwD
	 7DKSJSm2HZuzQz3L4NTEhlBAD0cPNZKKNiulZLdvMnsEjlAolxnsCpUKhMoMDzzVZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=lbB9+ykJAefBQFZNLDoq+3U7v7QxJ+de7MWSWbjHYpM=;
	b=r8IHv9/aY3PsgwrNFpHt2CboyZVFOY6gr8gdgUpUaMG4qGCGT9Er67Wm053LeCnRiW0d
	 PwyZ169i0wi47ZTv02NUEaCpwjTKfo6uDH0QCHlBh+j23AbA1LaZbcLG93kHogbV/NDER
	 DaxjVqPUamOeQTvMA3Ut3kyT3OQPa9lE1r7rzNcX6232uBlRT6VEdSSIES+qwmMIliwZB
	 48MS/M2A9aTFgB5YcD+a2vEniaR5RKYAIShUaDQc4B4deSldJ6MBQT7/nb4CbDf23nKvw
	 Anils2v57ih+oMUqaLq6aqfX8vfRQXmNGWLsmmMqwDw8JjiGr0eIPPlXsoxaBahS4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvBpWeNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4675F606A327
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 11:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvBpWeNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E831F000C1;
	Tue,  1 Dec 2026 11:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124605;
	bh=lbB9+ykJAefBQFZNLDoq+3U7v7QxJ+de7MWSWbjHYpM=;
	h=Subject:From:Date:To;
	b=EvBpWeNEvu6abgCjPrOb4ferCMzpdQPNc80wXPWSSc6V8LOXb3MUlH05ONoMNhfq2
	 wXDO7eZo4GyoAVRQio4/zZz2+tMWdSnKsKmyjfs1MbM9pcmKjQAE6xpuOjF2nulOzE
	 yNY/YkWr3JqGxZ7teB0+7xBS78jG15rVycHYMKp20ovM6/3BvTZuseIFtaAwceTjNX
	 EOsqd/Vbd2LDvuUcFZH8xt41baXNO7RRGTekcikacolmHKMri8IP2+/0C1Ijz/64by
	 gR5Leo4fNzt7yv7JfDEdMu42p/g0/cLE60XFdF0P7Ik1r7x/9lHnF192mfNkubImm+
	 IRaX++gIdlwwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B10D838068C0;
	Tue,  1 Dec 2026 11:30:05 +0000 (UTC)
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
 <179612460424.208624.4804524613829629150.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 11:30:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: virtio: fix mode bits propagation from device to driver
  Submitter: Francesco Valla <francesco@valla.it>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226034/
  Lore link: https://lore.kernel.org/r/20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


