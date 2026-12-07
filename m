Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642411;
	b=Oz9TEBKnfCHZXsRXCjS9VBkUX8xX3YTriIRn9d/8qgF2k86G9HnWyVT2wbkqQ23yF7+5
	 EU/k6tn2qBVNTzbrcRmgaq9locTCJPeQsxvi/9cnL1VzpssynNX69lcFad9COU8boT0lp
	 6zdSpAhvPuH6P7xSxnWKhAnlQ/v78xZVZJc7K4VrOCqPxImJ7edoWGWYWlMjL9ZnP9UbG
	 /4lR8u4ImRyr95WLz3xY+3fCoCJerHdoUUrFxaP4RSmi21+mzuKRJXqOuUyiVCLQB37gi
	 K9jiuokH7d0ZH1rosyuyhNPSIoHt6PgIW4lYW85xocK2+4AzCqowZ4VxMPzwQWvdn6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=wH9GhhspodJfdis7pNLCaqgOtXAemwlzt38/rqsxxag=;
	b=erQ1xm6FCFxm0MA/mNEaBB/dro3gmqSvf1+nnuUDBqWITw+9G1QeLGSjXdKcu4GnszSi
	 5xaYXvBwlJf8eeT2u1QwJe+vLEnUfYUSKDTaQTvCM3J8Krox2DV6myss/lke9j7SVc5zY
	 X7cO/fGkSkdRuFvZnqlwE4oOD8HTL57n2tHJsXNJ2ZZ9BQTM5rMs2uOjFRyeIOthFYARe
	 akylFabvp8kEESpd01K9N2IMgbM4anwgfCEF3/oGJRy798H57yTN0b+YWs0ceeyKmUQWQ
	 MHE4GsB4vk3saqwl01+70IdZjku/LvsmT2yNA13lmTzWD9llLpn89VzBa0NMYgNSOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEUC0MjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9AA606A686
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 11:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEUC0MjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448361F00A25;
	Mon,  7 Dec 2026 11:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642411;
	bh=wH9GhhspodJfdis7pNLCaqgOtXAemwlzt38/rqsxxag=;
	h=Subject:From:Date:To;
	b=OEUC0MjPk9rzX//yGgviwFPK8+sqqETyag5MC7QDOVbe5HWu26PNYelAB6Yj1cJ7F
	 K+xpsRmJUScYH7CNeVxhZ0EJxIZuKJLAOb2S82jubvqeBI3HsV+KRS3JFBxjuFC5b4
	 wSmb3IfErgZXXORn6iiZX1sSHLAEtPGMcd49Tew2ckwdcIhBYTCT5JERxpEOTkDWYZ
	 n6Z+YdIh9QcpoafYAk5sskVD+62cPkvFVoX2AonUX6nbSPhvUjay7G1tJW3P8CSsng
	 IvEa5hEWpIu3JAtGBeBg1FeWOOPqhizZnFUtPN1VG38sFzDjCnYPiW8964OlLDRZkp
	 s36hmqaMWc1Yw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F4053808236;
	Mon,  7 Dec 2026 11:20:11 +0000 (UTC)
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
 <179664240955.3586378.2463639716669095381.git-patchwork-summary@kernel.org>
Date: Mon, 07 Dec 2026 11:20:09 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: Fix data corruption, uninitialised data leaks and bounds checks
  Submitter: Lee Jones <lee@kernel.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1215928/
  Lore link: https://lore.kernel.org/r/20261119091810.3440619-1-lee@kernel.org
    Patches: [01/10] spi: fsl-cpm: Map the zero page's address, not its struct page
             [02/10] spi: bcm2835: Store native chip-select GPIO descriptor per device
             [03/10] spi: ch341: Limit transfers to the hardware packet size
             [05/10] spi: topcliff-pch: Advance tx_buf between DMA chunks
             [07/10] spi: cadence-xspi: Zero the tail word in m_iowriteq()
             [08/10] spi: fsl-qspi: Propagate clock errors from fsl_qspi_select_mem()
             [10/10] spi: cadence-xspi: Skip tail read for qword-aligned Marvell b0 receives

Series: spi: Fix DMA, bounds, clock, and chip-select bugs
  Submitter: Lee Jones <lee@kernel.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224611/
  Lore link: https://lore.kernel.org/r/20261127153158.2969573-1-lee@kernel.org
    Patches: [v2,01/10] spi: fsl-cpm: Map the zero page's address, not its struct page
             [v2,02/10] spi: bcm2835: Store native chip-select GPIO descriptor per device
             [v2,03/10] spi: ch341: Limit transfers to the hardware packet size
             [v2,04/10] spi: sprd-adi: Do not copy uninitialised data to rx_buf on read failure
             [v2,05/10] spi: topcliff-pch: Advance tx_buf between DMA chunks
             [v2,06/10] spi: cadence-quadspi: Validate num-cs against CQSPI_MAX_CHIPSELECT
             [v2,07/10] spi: cadence-xspi: Zero the tail word in m_iowriteq()
             [v2,08/10] spi: fsl-qspi: Propagate clock errors from fsl_qspi_select_mem()
             [v2,09/10] spi: cadence-xspi: Advance tx pointer between Marvell b0 chunks
             [v2,10/10] spi: cadence-xspi: Skip tail read for qword-aligned Marvell b0 receives

Series: spi: spidev: Allow userspace to request DTR transfers
  Submitter: Cheng Ming Lin <linchengming884@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1227703/
  Lore link: https://lore.kernel.org/r/20261201065202.2667609-1-chengminglin@mxic.com.tw
    Patches: [v2,1/3] spi: spidev: Allow userspace to request DTR transfers
             [v2,2/3] spi: spidev_test: Add an option to request DTR transfers
             [v2,3/3] spi: spidev: Document SPI_IOC_MESSAGE_FLAGS

Patch: spi: virtio: move freeze/restore callbacks to virtio_driver
  Submitter: Francesco Valla <francesco@valla.it>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1226030/
  Lore link: https://lore.kernel.org/r/20261129-spi-virtio-restore-fix-v1-1-97e99be95d24@valla.it

Patch: dt-bindings: spi: Add compatible for Qualcomm Seca SoC
  Submitter: Yadu M G <yadu.mg@oss.qualcomm.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1220681/
  Lore link: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com


Total patches: 22

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


