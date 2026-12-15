Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337207;
	b=xxXRTVNMQm7ivtcuvy/CP6pTBObZsN+k5wBHV+lOSkQXtQ08b2QaLLlUyMGSiCzVuebg
	 vUdRF5YssWRkLi5LWG5IH7JFlTbsbHCPEldn9mGhWSI+R/FDZzDnZg8D09UjCpbjdTfUn
	 rBUq3AJhpq3ijbRBtvou9KTe7TLPAsV3T/DzDFwExfPkYnj937IssXedkIuTZI0NPhfGs
	 BrmFPc3UQGITRvfuoSowuYTD+1LtDvl+55ciBEDbm4l5W8YUwcbEjpmAvUDGnQxOuYLB8
	 0cl+8U7676tcUOzWooKE5D1oyn0D5NsYHHVCeNyOT+Ek2PxDK/mhK4xFygpM0AOT+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=LAR0rCQBKRT/LFhHwo2ndMjgjCYTmCZ07zcANxlYDN8=;
	b=u3bpyASvQGYxFDSyqfRLEtUemWO6LRI6QTooMQRagXr20zQsMuiJRuiGVRqkGLXMrsA3
	 dy9SgHMAyT6FUwFewco5slVIjLMDxwEswXSoL94VBhoIlpdJ9xnYa1DNPaiUpC0WC3HmB
	 2kCgQjPnyoT+R+RuxuBvFjgwark3n9AgccK7sBtW72Ha1/k1ytwbgpDPkDUAG25c+q83p
	 +UdNS4E9h14SJEqPcrCIXosS/Gj0PsEgCxtvFi2vtXBg5G2u99rtdccpSCT1eLOELCDTG
	 Wns3QRIQEvt2CCybwZFcDC5KMZxdtWROgrQhzlh2ZrZaIzfVSNoY8Xl2in3bvmEhbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmOVdoj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FE9606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 12:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmOVdoj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055E41F00936;
	Tue, 15 Dec 2026 12:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337207;
	bh=LAR0rCQBKRT/LFhHwo2ndMjgjCYTmCZ07zcANxlYDN8=;
	h=Subject:From:Date:To;
	b=PmOVdoj1hJ+eNZ6/CbDbzq6o+Q3oCSPLPyMQvfQuePco8BTVuSgk7I+3dR/KajPKn
	 977nlLglgg4Avgljd0INpyawUTHYnzPxwX9XTCJhfWd+qzlRi3QZwOsGXDUOUrWnrI
	 mPw0FoovCHYceHy0gQTb5g6+2qmJwzNQ2H6YKPkC0DKOnOqg4vIDXfN4kUJphVGfdV
	 yeOrAO/3KkfeNOx/YCJ9dP4uTFyZViui/ZZyCisdmEdW9NvCnkTgpPIg9Gfg0xo7/p
	 kgQ/rsiuFY9dNOsLqmzPtbvCnTxkJtfSk5GpFumvzVL6ZgqJY9555WynR2WbAY07PB
	 mNdctKuZGTipg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D405C391B07A;
	Tue, 15 Dec 2026 12:20:06 +0000 (UTC)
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
 <179733720544.4089464.18295223947376259389.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 12:20:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: stm32: disable the IRQ before releasing the DMA channels
  Submitter: Hao Jiang <haojiang@stu.pku.edu.cn>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1240932/
  Lore link: https://lore.kernel.org/r/20261212092855.2753230-1-haojiang@stu.pku.edu.cn


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


