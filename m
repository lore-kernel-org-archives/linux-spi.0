Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821117;
	b=V/DNQk7xdEx4ZaNHvu84SEkm1QTB7e5YSw9l1a6AOL+Hr//198c2TgK+iCS5jPzPTMtd
	 Xb2F4GZlfmAai+e73wLCHHhJddTjs84Zbf1RCAo8LgcYt/INzDNZBcoW9mpS0bUVlO3sF
	 9pNPLDxtziFE74B/TAoRJHB064D5MtqY/gIqi8KoPaH7mUee6vAMilReGPdCEwe2/ffjA
	 KvBReYBWdR4PR2Ug6Ih6ALErMHSgzel53kP7jcxpxKiei9tLUhxEDet2nfU/nE23nxmn/
	 IHCT8dre4rXixV3YJ4+dTEFPN+LpKwJh5AOJkbewfRkr9apLydqkiVgF/daDsaMDPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821117;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=QIEicbo9K+KW1/ZZRIji4EV+sGdSWp6zvUu42vz7Kxo=;
	b=pqxqEdJ/ndBwLODcbhRopO8fjlttSRYHsH2iDz8FJaak1QqscyAXHgqyWa7i3uGnZy47
	 Lp1y/0olMTJBLwQ7Pbuy8a3APEKk9UMbkOt1EfgnVo9vVo+AenBBSO9+hqf8yC5QWMt6Y
	 iGChxhycNy49PkjTHSvihbqPkJidGAX4UiEMRQ868c8Snw6i2CSkNUgnKRIfwO69CJJ1K
	 IKMTI5A8t2w/75EoiUFKQZIDmouRf03X0g28AVDG+EkC+/Y3ZIIS6M6wzexE6l+PCwatm
	 kcMulDAnuAHkjWij9npnluf8Uv1kJINWLqx/AzBmOsrucdFx9iTgZFFvsV2fo4l8dJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1GwFPoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A10C606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 12:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1GwFPoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00451F0092B;
	Wed,  9 Dec 2026 12:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821116;
	bh=QIEicbo9K+KW1/ZZRIji4EV+sGdSWp6zvUu42vz7Kxo=;
	h=Subject:From:Date:To;
	b=N1GwFPoeYLpe5Vmb6tSekDnM6jQAIgJyvOgcERy+WlGAHoZp70RhkZiZ3i2ZXO4D9
	 uuqNjdLtljUWXvTvdSGYks0c74puitPkthoMEwMdfteksr1URwgR+hMqCs7rtJh2BP
	 wk11wmHLTtsgA7uCe0CE+xMMNKuhIUGd29wssGgmlQaM3m/1INYhOOe3/RVFXsrT3n
	 kW6g8YdQx5Cdc6AQHikiGR7D5GJGn3MPEWoMcyDtY0jYmNDdDiuMLTpvZeek7KnMLr
	 6MDzDt5sHpcf/mhLHAzNGd/f8ooJCDt0ycQvoYb26RGf8apotNOpWAs65/eYuLEh7P
	 VLjJSWyC8zEcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3EE93809A0C;
	Wed,  9 Dec 2026 12:58:36 +0000 (UTC)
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
 <179682111545.1867625.13281152264265520597.git-patchwork-housekeeping@kernel.org>
Date: Wed, 09 Dec 2026 12:58:35 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: cadence-quadspi: Stop controller on shutdown (2026-12-09T12:51:55)
  Superseding: [v1] spi: cadence-quadspi: Stop controller on shutdown (2026-11-26T05:20:36):
    spi: cadence-quadspi: Stop controller on shutdown

Checked 267 series in 2.92 seconds.
This project currently has 17360 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

