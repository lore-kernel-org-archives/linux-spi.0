Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608688;
	b=HvxIciI6pMhGqNWsC8HacoU30gM6FBOj2dthN3F3H+mrmq1zYflqlXhp5pAjbnMRZ1dd
	 DPGUesqUMBUZrRqVQLg1ZrcivGW7l25X/T5Gn7Qn7hoQy8QPUvtiT14hQK7jDJigeaiV9
	 EOVQKPmAgRZZo/Xo0rPc3MQcpt4DRU52fS0tfjCtlQQeRpJD2GtqywLejHdMfpw72vBSI
	 sBIU8twkNNwK1BAYpcsUYmbkokR8tPdxhzQ3/HMcwLQqDGC6rt+2EWp3+Ql2SndsCK0oH
	 hxd0G4eEE0lGO0/N2B+1l2se3RuqntVv0bEsNY2R2j08gNxFMaLcrEAaCivBLFadc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608688;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=jTDwKY6Yu7sN5HAlBpXNyMjkXuMAx5gh+T1mT0Dz3Kg=;
	b=FNN4sH4r8oUukjn2oxTTB53TL8VT41BLz8BFT8Kfd9dqusz89hP/9GChjTziHksDH9aA
	 W+9zI/tUTtkFgxpWtkTxUQ7clxreHoE4hvwx+CjcqjRnVlJrGTafGILjcQLX6Sp6qvIYo
	 2q0FuwkHwnDe4g93o3VWQHQgloqvmS1yC3tVj5lCVS6thh/gxDc3btfJsUvJSuh5wSiFw
	 CvTsj3R+4i7xpfojxOreMxDo9q9VtzotLY3ZlaWtCL4om9CWRhqC6oeeF1tQsy/KW3qm3
	 NPxFXvXS4GceU6JsSMsHsIp1i74BKKCDVj/iIa+VK58x28LFuA5+DUSJaY1vAJbm6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjsA52Nj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63080606A31F
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 01:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjsA52Nj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0F81F00A07;
	Mon,  7 Dec 2026 01:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608688;
	bh=jTDwKY6Yu7sN5HAlBpXNyMjkXuMAx5gh+T1mT0Dz3Kg=;
	h=Subject:From:Date:To;
	b=WjsA52Nj6XwnlXMiwZE1lCwzD3xEocF6yStYbuh76w9MkMYA2whCLWDwJkKGXDA8y
	 Og30gtjxQou/lr6vs5wUoFkolo12ipmy3xWoPbT+XlpN6O1NlVHZsVOEhjB+p3OLPb
	 6r7a8gDuiFi07/b0YKcQdY4pa5nFCbM8a3MxDk/sU5dFqM7sWaH3WOF4fNqoorC/Mw
	 3J8Fppkqamqn5ecQiJii95Yk+jpn572SYABmxuoQHeLvNw1lNmYyZfKvDfdJbsu/lq
	 voUr63jKRf0HIag8/X9HINty+rZdxrP5lH+dz/DoAQ8Mzy57aB+fBxzVT84jlJj4xa
	 SGwPm1RwcQwYA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1EF423808236;
	Mon,  7 Dec 2026 01:58:08 +0000 (UTC)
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
 <179660868677.3330526.11365611402863020874.git-patchwork-housekeeping@kernel.org>
Date: Mon, 07 Dec 2026 01:58:06 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: loongson: SPI-IO driver for Loongson-2K0300 (2026-12-07T01:47:18)
  Superseding: [v2] spi: loongson: SPI-IO driver for Loongson-2K0300 (2026-11-30T02:33:00):
    [v2,1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
    [v2,2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io compatible
    [v2,3/5] spi: loongson: Add spi-io interrupt-driven driver
    [v2,4/5] spi: loongson: Add DMA support to SPI-IO driver
    [v2,5/5] MAINTAINERS: Add myself as Loongson SPI maintainer

Checked 264 series in 3.19 seconds.
This project currently has 17342 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

