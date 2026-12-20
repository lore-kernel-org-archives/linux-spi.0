Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760787;
	b=ZTByznrHCokEd+0zQq9IbxX1bPv2gOWAkT5SQ/DbzThnRMN4oCUo+iXCHtsOak0CjvaN
	 g9RFsSvt2bzujlYe4P6l4s01twcFEfJWb7NHqlUwngeVsoeS0mDmML5DzKnANNnHDoWwt
	 5X/TkttHGv3sPjZON22xXJ/JYNL3qfmnhQoPKaAKJhdasr2zgsh0dHCLI3fCNHPeZwT5W
	 +lBGT3wx1lIOKXVhOfZy6AaYsNHZH6qD+0QK8fR6zIo4Gp+cnqgCL8HxQ+zOHfNlZtvLP
	 5F+nT4jv6gpTcsLT5G8xbC+KeqFJZrzfSFXc/ExEnpIDBH6ZP/6w9i7dv4NpF+mOuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760787;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=rplFT892Dqf01yBcafGqMmGPpEtgWaSPo5glEaUCT84=;
	b=X4PEYtlG1y5o9BhwUPyO0QSySwOWUgTL+cKz/YiOi4XQrolmzo3kgojxowCDOhpTysLc
	 ztk3XFLOhV/Gbp3B0zv04TYjkCZ607OPw7GxGFzbzKf1d084CMScECrdjOSwYtl+3Suy1
	 YK+H+fdqHPCFD6gF+SVGQAW1xStArdDWHltlG2m1xgzIOAWpsNiS2uyUbk2A6B+CsnwTU
	 bkDxUfPk3JrOwG/N3sHnlnHYAhy7jqRuW9yFrlvJgIDaKEeXWqpomi6lDMLIRap/0ztef
	 Exra9ui0fyQFJNGIDL8PH1w9i2/RqY5VIMonO8Yu2Ea17KEUHSUjr6aZyn8w06K4iKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dJT9/tck";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9EB606A31A
	for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 09:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJT9/tck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DC51F000D9;
	Sun, 20 Dec 2026 09:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760787;
	bh=rplFT892Dqf01yBcafGqMmGPpEtgWaSPo5glEaUCT84=;
	h=Subject:From:Date:To;
	b=dJT9/tckiIu5pPhGOW8/b6Is0JgYlAKi5lIUMEIxdCbjoiKFc6qnVAm5t7glFU/B0
	 tVecxMNVmtN3dbWv8qUiScp4WXhWuV/VM5LhyO3Nl0DoXCzwfW+hhS7yDnwOyeYxUZ
	 0HNo6sB6U1dtKPjKLrC6sKzSWZcBQWhJ6M8eFIifR91+52Hrp9fiVy4GSjAIcCP0ur
	 cn3BtRUWtNr7fREotnhPz8j1ocoZqvnInSOzI0xZbUUGcqBnXMohr5gokze6dpIbL0
	 BVJnjI1mQCD2bnFilYJTqx8BQDFnSx0wAWQ6bsa/9LkdtFrPppI5lGj8PumHLudduA
	 aLljfXxKJh1tA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC12A3AA93A2;
	Sun, 20 Dec 2026 09:59:46 +0000 (UTC)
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
 <179776078565.2709543.14008890563571238673.git-patchwork-housekeeping@kernel.org>
Date: Sun, 20 Dec 2026 09:59:45 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: pxa2xx: Load idma64 before the controller drivers (2026-12-20T09:56:47)
  Superseding: [v2] spi: pxa2xx: Load idma64 before the controller drivers (2026-12-17T19:41:57):
    [v2] spi: pxa2xx: Load idma64 before the controller drivers

Checked 283 series in 4.15 seconds.
This project currently has 17463 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

