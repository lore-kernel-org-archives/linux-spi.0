Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065805;
	b=Z6qxxmncXzNOTJmoo8qYKpsCtmTZTlOCTGSbIJc+JAjWu0T7uCx6oe8+FhVM4xJHVmF8
	 d2LTbf40+hNowxlEZ3ZpI5yMydXrZDljW1FAO5tai7103ij06qWn4FlTqBpzwI71ktoxN
	 URHK4Bj9hoDtWfrKf0KUYdQ3w6M+xcBEyZCxXi6eKFkbkXwy4RifqCOk9Geq/LfNLkZcN
	 223AVY76j9mF16hRTgskHIu+Pufm7QSCR1TFSeR/K+Z+kUFyNZ/TLWAAjFNyD4H1fYru2
	 RMnEYYn6qHch7n8mA13zCmfSOnnuEnoiQVZ4MVPrdvMvD7WquGoiwONwXSii4lr0SxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=4+6UXxMV8+MSMlQkARTO2zhiwO5eXEteSN9hX6/d/3Y=;
	b=btJVe6rE4vxCWuf9XSPUqjWYV8pz0ozGeaClCubW0X3SnN8BPlPWeclpDAzVfTUWJBq6
	 TKfAhMlXXrYtsOwUsV2vVh8rR9Yr5ESo6A8hK8ax6EfWIp6cQjdO9hiCzY7+lB3VrOQVw
	 850adHrvF1U/k9fTVra1UEAQIlZL6XHS350pMoaCTMmx7YG287OM3LGKRw9uMJM9G1ZOY
	 dbHWRmfMiAhfSYku1GJrmb7pORZfjMvcKpScxEamGred4DfnpC3R/6JKek8c0yoD7GaT0
	 JwIR50vlwOh4QJCCwRAE7gBOj4m18xas5tr0zZspYbwAekYRzpjoWnf6doJgTe5vALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q8+Uz/Jx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76574606A325
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 19:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8+Uz/Jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A72F1F000C1;
	Mon, 30 Nov 2026 19:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065804;
	bh=4+6UXxMV8+MSMlQkARTO2zhiwO5eXEteSN9hX6/d/3Y=;
	h=Subject:From:Date:To;
	b=Q8+Uz/JxEq+TB9udLm70bDVgG6jQX9pB0fDAYTBkfPdIG67Grqluauo9ymrKjCwPa
	 aItf3Ex4Cl1L6MxIewFkuHXRVTvQdhRG+qsz1YJ31vClDKFXmur41hTNwGyhK3Dm4D
	 g6MmIxWOHVuPwzZt5Yiza15CKMP2GhyZoehBLtEIcrwbQEoy9LAdRIVvwasB7kXvln
	 Y6E4dZCx+D61ZMpHjUqOSLNAEETSMw2ru8DDUmlmjqIFRjRMSzZcUS/WnrXQWzu49n
	 U0LqwwRSTql+afiecDOBho3ktHIHdtYb8ROrraCBNy0t/6uqqVd2O3bAkbBtA3LF7f
	 fbAxE9fmRTAxQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 73EB839E8A6B;
	Mon, 30 Nov 2026 19:10:04 +0000 (UTC)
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
 <179606580308.3497885.12866877346661241230.git-patchwork-summary@kernel.org>
Date: Mon, 30 Nov 2026 19:10:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: stm32-ospi: Fix runtime PM leak on resume error
  Submitter: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1225545/
  Lore link: https://lore.kernel.org/r/20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


