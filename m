Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274805;
	b=JBoqLM/q1+gxTSR6eDXxu6okDv6ksQ0pcotRVSmiZeEN1djtJyKX4MGKz0+nIpgOYMLk
	 9TYW8Qcfl/e1k/3u/aGlJ1SAaj7iaylulMniLwNbQcReksWiVy158Mg9ou801YxFgE/bV
	 cs+xtgcBX0+l7YLCd+U7Eae/SGl2DOmGRWlXtAdo0NpGlAIFNjkPWy+m+pf4I+4QVyYLy
	 j/UQGxkcan1MEpJTfV+Cjfg6sWH7dJP6GUGPjdhto+5/SsJqIFYyhiMOdpu94WkqAwsR1
	 MxlNP6dPoPdfCzFvb4q6Wfcp0/M9y1sDBWcM7zoXmYSQdu9Ds8lXZY5OKIV+ZxofBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=Kjm5z6SzqcBNbfu9MA7w35BsOpL0g9VgSe5sTwoXSu4=;
	b=MYEUOqq42qGi1cH290RdSD5Q1mJIyYtAv9J4ayTzQQQn8eAh12Ih2GJR0FIWUKW2QgWv
	 1uHzm/Md1eOWNAQJhVGvNRZX0rctZ6m4c4opB6wndigEQchHfSaLAScbCiSNou3Okyo/T
	 WDZMWnrwil6+V0VwMpUwWAPmBi3y4khmFsqC+jWon+7jEVKF/i/gxA2YoYDb0TEC9rKop
	 01YflJLKMIVEjqVnyhsLWBlJ+ktKm1jG0jlDiqEcCbZYf0kZsjDhB/yxvooQOZ7WJi4U5
	 Wnkq05YXQvCNZr70lSv0uQ0EDMIUUgGWM/xrVkUVAmO+GA7RuQv84VakulQ8w7v2j9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2uX2fIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7A0606A321
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 19:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2uX2fIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DCA1F00936;
	Mon, 14 Dec 2026 19:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274804;
	bh=Kjm5z6SzqcBNbfu9MA7w35BsOpL0g9VgSe5sTwoXSu4=;
	h=Subject:From:Date:To;
	b=F2uX2fIMc5pS7I6FBUwDFfEHw8LBUk0GZGabqhkUPCeIKPqpW0UHopfjkJLPRyaaz
	 CoUPPUD+1OUkuKTltyu1wF/BGtbJA93aqje5J4cBP+J5WeiC/dtMFoxfHE6xt6F9Qm
	 XHpZBQiOx+nC5T+ke+/ru9kNkMB53lNJk4mKuecHWGIvfU6QkBhyq8mAj0hDf+YJ9t
	 jAmUVbTQvUldeQxWeTiZAzETka1D7kqDJYGhpSlz47mRTMq7Sc1dA1GFJCOoDC5npA
	 W8LkxZnKCuZC6B2i9Fpu5PcdGH71MePy8CB6NYvVc8+epWDVyujY9dgtGiz+Wv+re+
	 4ealG1UkDBuVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BA6BF38068C6;
	Mon, 14 Dec 2026 19:00:04 +0000 (UTC)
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
 <179727480369.3600166.11157632390045852831.git-patchwork-summary@kernel.org>
Date: Mon, 14 Dec 2026 19:00:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: dw: add Ambarella CV75 quirks
  Submitter: Long Zhao <longzhao@ambarella.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1242627/
  Lore link: https://lore.kernel.org/r/20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com
    Patches: [v3,1/3] dt-bindings: spi: add ambarella,cv75-spi
             [v3,2/3] spi: dw: mask the whole IMR on reset
             [v3,3/3] spi: dw: add Ambarella CV75 quirks


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


