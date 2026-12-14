Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270606;
	b=xRVTA6tpFyMlYT3uePZaKozrQp+/6RBp8Xi1le/7WsTaTDtMNMsorI9xt1uYjBc1/8W/
	 AEN7xdMsWQzTMXBqadj5xfxwc2+KOOMSP4r36DOQXaclezX9YCsk9ay5e108BdWrdPTRt
	 ql/6QhXMV3wMisxGIbbqUAVxVxQDQGM+b0AFQjuoiw0TtDp1T5kLxmtM00anDXW4XZfO6
	 wiRx7eE4N+8B+YIdK1Rnttzud/y/PURRmutI8db32G1MHN3oW7xn/LT+pIvjEtuFnLdgm
	 0Cjfu8/GhRe6x4/SWhyuHBSmL1ZGPU7Edj0BfYAH8e3I281Uf765BlUQbW20fvUTDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=tz6R2zfJjDn4KMXcy9bulVWU660pe1wdnEYi6nRZ0SE=;
	b=SbJ3NLVDTL4HZgULr755Ddf0ZRFjfneUxkg+RgO4NNiFfn3jitXia6WczPn0GrPR53fn
	 6M0gOOLXBeZ4kWF5yCCbvHpvVaVlZZ76/rjfm6Ku8QYenql0XajiPAN38GHfPdONf4uNy
	 8BaxAlmEd5YjuX9DykaaPYZatK3m+5XqdagB+r26Gji2g2KzBFro8sktCCOAQRfCGZyYm
	 snXDevH4ESfTJuGjXrqbFAyLykyRXBFqvY/TJKa5XhIYsOCGnXILhanVX8cw31hRJlxy9
	 8PtbQZR3zPpEpkQLC6Sj/9OJZ4+KypLUnjjIA1Yp6LBd906tF+6qOiCvHuvhfSyMZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kK/o4/7N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF4B606A339
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK/o4/7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451E71F01565;
	Mon, 14 Dec 2026 17:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270606;
	bh=tz6R2zfJjDn4KMXcy9bulVWU660pe1wdnEYi6nRZ0SE=;
	h=Subject:From:Date:To;
	b=kK/o4/7NOKGZAbBVnv+umhuJd55hYf7VBJFTwe+eINeVGX2Ho9W008h7KCaWUtR/o
	 ziYUgsGKCr/0jGHidWJ9HIlCRbOny+too+mKbt7loAdMpGVfgj0qIE1ETp06zll0Hf
	 t/+/k50CTpK5CpFWh135g2O6Bie1fpKrFSuvZjufU+zKfCjrEV089mw//s+7SYrLL4
	 9KjkMz/8xThS8vRmE8QQZrcMfmagmdoVitVVdn1MyprLC5K9poo1UraJZV5rJlJzJb
	 au4B5WURhs+7JubjWJiRSxHiOaqqFp5Vg01zCaXHqHgS+XVaZ+BtH43apBkSwnY4to
	 JMho8vPsWTj0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F0D638068C5;
	Mon, 14 Dec 2026 17:50:06 +0000 (UTC)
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
 <179727060471.3086630.16122676138360938522.git-patchwork-summary@kernel.org>
Date: Mon, 14 Dec 2026 17:50:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: mpc52xx-psc: configure PSC before requesting the IRQ
  Submitter: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1242662/
  Lore link: https://lore.kernel.org/r/20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn

Patch: spi: omap2-mcspi: align the K3 DMA transfer limit
  Submitter: Markus Klotzbuecher <mk@mkio.de>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1242882/
  Lore link: https://lore.kernel.org/r/20261214114728.1410496-1-mk@mkio.de


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


