Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128807;
	b=pADu0yDAULJp+Gna4w7Fx3GCQQh6z3zZb1E8vBV5M3JqDE5LxGiXA5HfIwliJZSvACzN
	 ro2lTFvgnuU+kZbCEc5F89NNevgG0nG8+Lr+f2TAwBastkUEWdSJdPaN5p0UcOw740aZW
	 PWAehT6YLEXYs9IWbD9hBnwQ6RRk5Haih+qS/x0tgFlpDgmD0TdYdPF2oa0q6QUh548ZW
	 SGBP01LOV/NiC69w9WFOlul1wrUxqIeCX1vlDPn3PxIE+oxccEIyRm5/goESaHGw6oyfi
	 ZkV0MkPUyZCFfICfQN83WJ7tU7Mv48R5R6H3x2Q6HI/oHETZzjaN1wv8yT1WWJ3EN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=ppCERM/KFDAThfpmcv9q7OJADGHt/YXhEaDaZubnG5c=;
	b=F2fn3QHBlg+0whJ6K33PegQweCledbOnBsO+c//5B0ri/juC3G1s6l+Hpg9G3NTU2VJZ
	 TzEkph7A58wuixw9gCjE3D5df1pE8SMfZf8osa4ekG5LS8h4wnp8v2ZxZ6yhTG8GjLFxx
	 jaT4Iw5z1dGOWMcc6Iu84tao3KXhssjHC/W2dCnzGYKA6KkDUiqhXgN2BK50VYgMrdUiy
	 hBVoX3uUZKLdOdpUmmKQbAyzaNN39R0cYmGtL8ww7VnMipbHHEyr/2Y+XLErU9yvmyVoE
	 EeFHQSTyzSUEADjOWb32fpITRwtVkkUqKwqczFocsnZNM5updO7Gr3XFWFe48tYhDhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dizyLWRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36302606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dizyLWRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38421F00898;
	Tue,  1 Dec 2026 12:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128806;
	bh=ppCERM/KFDAThfpmcv9q7OJADGHt/YXhEaDaZubnG5c=;
	h=Subject:From:Date:To;
	b=dizyLWRVYRvzNgy+HFCPh81d/EXeDpxfyt2Kj5OWX6TKm5x+0WXaSHaseRMQ+fyTR
	 KdNQE2/2uN9L9AlOVDJB+7bw/26U52F7dJU4Y4Y7mlFjMTLo0UR2GYPUr591m5ElR7
	 P+CzfVSr7QLpQzi7burhU0T73xnRtV6uqzxIAYBdQ9tF4C9BjfHdbJdrw785K7p222
	 H2xhC4hK0UC8cgn4Ywz8SUKNu3U1wR4t7/3fH38rg0kvbKwAEU6Ww97nVwKUYuw/1+
	 fe4qP+OXawfvNqIdLbRsVSHlY/2VpJNKaNbJrlDndWubhYQYX0uhZf636zDT/4Yaz8
	 /AZofKIL5i1mg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0F1938068C0;
	Tue,  1 Dec 2026 12:40:06 +0000 (UTC)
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
 <179612880527.247535.9893037616921474089.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 12:40:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: ingenic: select REGMAP_MMIO
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226856/
  Lore link: https://lore.kernel.org/r/20261130132420.83521-1-hppiscas@163.com

Patch: spi: atcspi200: select REGMAP_MMIO
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226855/
  Lore link: https://lore.kernel.org/r/20261130132320.83331-1-hppiscas@163.com

Patch: spi: amlogic-spisg: select REGMAP_MMIO
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226854/
  Lore link: https://lore.kernel.org/r/20261130132216.83127-1-hppiscas@163.com

Patch: spi: npcm-fiu: select REGMAP_MMIO
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226884/
  Lore link: https://lore.kernel.org/r/20261130133643.86108-1-hppiscas@163.com

Patch: spi: realtek-snand: select the MMIO regmap backend
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226857/
  Lore link: https://lore.kernel.org/r/20261130132531.83759-1-hppiscas@163.com


Total patches: 5

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


