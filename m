Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291896;
	b=wpb3ogB5rcowKq0YkPc/aHrf0J6YriK64R+HGmycsvATsmAXR1n/XFeFNFUCx03NpeEy
	 5QHVCv21s1Qt9UNxofTRqGedIRwsxkbsTTlBFUgyRUizncAHmYtAzcHMsVgoVSQZp9aZH
	 GdrR5o+4egmPdgmMSB3EPssKynIQ9EgWeaeXmsNb8VtSMFlOMY5pbcu7eiLIp1t//KW1L
	 /X0bFyivfKzb580UslbfazW2pAVUyjD/qx70rF7KvcCirmOLUza6h9a3bsbTkk7ILCxXL
	 KK97xco5q+JF1k8cl2w/7aG/KNRc/eQSBmEJczbYWzU+f0dZAxWQU0mRUzbNuhUJUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291896;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=0/BeCGwZnAiloc9OQcXbfUM3vEEk2CyLB/PazygeueQ=;
	b=vVRabLyj7SVsNh3y8EDrz+dG72hZw5eH35uWz/cRlDo3DnxWqgbNr4/3wEMaWqwdDmHN
	 sLm0HHWbOOqw8hpZ9fa5n1ZSGRO7X6oq5mOhzkwDLHyNLgcbyGM3H4B4ag0rNiXVcjn6G
	 9d2rqmlc44KtwdDJ7h66NQDFxBAk/QWzdNtkHgBHpQai5THD0ROelJHclsW3cBdBe9crw
	 CUTcbKJw0G4jr3QaNosKPQjG5V0U5j2KSKi/7sm9w/f5D1iZFY6iQ5kNXzNiRqRsicXTS
	 fmP2Ubg09jnmAbxUgR/ETvsoF7o1f54XqZMekhtZXi6TYFT6Nijz/ybJuPs4E4MW4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YczLGgoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9E0606A6B4
	for <linux-spi@vger.kernel.org>; Thu,  3 Dec 2026 09:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YczLGgoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C041F00896;
	Thu,  3 Dec 2026 09:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291896;
	bh=0/BeCGwZnAiloc9OQcXbfUM3vEEk2CyLB/PazygeueQ=;
	h=Subject:From:Date:To;
	b=YczLGgoO96JLtn9YOwo1faK78LBqhi3ziggNsuLSTCh9BFjOWUfBNNqJl5dyrsdaU
	 MtdZocLIiwrWimSMju9ThHTTc7ClHuy0vXfWX+UL2kODrCT3Arg5DFBtNUC5Z1890v
	 0Pt5WhzAMp26pbjR3pquNNCvvch9RQ6igPTx9Xaoaw6PI1HSMb3i26Ui3VRl5ptFlF
	 CC9eP3HTMo7OlaIIdDiUhNcGE/9ZpEwz3+VWSD0rP4NQaFg+orO1NjwWJ8J4BbzS7m
	 AxdgIeVfO2Cn4HSD2mx1x57yTuEG0aTJF31moq/yuXOqUdClCQZxD51oADXLq7waSn
	 EYF9VZJk9x/mg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8A03808236;
	Thu,  3 Dec 2026 09:58:15 +0000 (UTC)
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
 <179629189461.2492937.9971698720749368947.git-patchwork-housekeeping@kernel.org>
Date: Thu, 03 Dec 2026 09:58:14 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v6] spi: cadence-xspi: Add support for panic mem writes (2026-12-03T09:11:08)
  Superseding: [v5] spi: cadence-xspi: Add support for panic mem writes (2026-12-02T13:21:31):
    [v5,1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
    [v5,2/4] spi: cadence-xspi: Add irq-less support
    [v5,3/4] spi: cadence-xspi: Add support for panic writes
    [v5,4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line optional

Checked 270 series in 3.05 seconds.
This project currently has 17341 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

