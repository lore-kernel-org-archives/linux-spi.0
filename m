Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889496;
	b=WQulZIg222KLlvCBA6numw6XxAWLd/DKS1Vr4OesNecu4WqdsRoAig/tVTcBPdvi05jK
	 y8fNotAch+IryyTK+5HvvXAIErSAsnVV/xrGkSayyPk8CIl3e6L9ev4JuQ3+evAA/gF9T
	 KAu4jzH0w+ZHD5hs1Gm5ko7AYOdNrcFW8I3rf200zRIEfAaxqSZts+tTe0+2eM2K0VB75
	 NLaGD/WyQuFN9fiOTAOlFujmmHjblZ4hfks9MScrCDEGqZydVwm+ysVZQUChjyFhgiMs+
	 +fMlBxtfCPNJUQ9LOSyQtGhoc9baKf45u1QmI+lp5kQtBHYkyJvx3ciHSTKqjJOH4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889496;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=nrJx9smELblqNLeVCWZpbTLE0MVFuC3rebx73p4+ctM=;
	b=MuHIRXSWex7XIcXmlxJREU0M6MkjZKKic0zmaENaU97Lk7Cl4XPwDag7n6DI9b5UG1jP
	 y8B7uR5PjsH6FdeeytuR+3rT7aw7WeHCv2Bm2OTXQ+xzsnGK9r4t6zkN2f4DiJ6bMYTOj
	 BI+r0x7KKAOj43CbKU7MRe7PKl40Bss+rOHHOLWOlmS5QhTuAeKg2DPnkf3VooOcjIzug
	 aF5DSAU8GQUzel37QV2Q74GgulHCJyYfPM2yeb/Xe71+byBxuOyIui52fRadjBjdhJMvG
	 c+tSue+s1XCzcX/DEIRn7rEJrF/1q56VDEt3IK78MqmkXwNpfQmQtH7sp6D/kUU0kEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGhcQDI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4A2606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 07:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGhcQDI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C0B1F0092B;
	Thu, 10 Dec 2026 07:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889496;
	bh=nrJx9smELblqNLeVCWZpbTLE0MVFuC3rebx73p4+ctM=;
	h=Subject:From:Date:To;
	b=nGhcQDI8xHzaRYzhWfGJRQ5NH8mLhJG25AwvaQj83P2ep9IfFmuQJj9pySYs2d21S
	 QW65LY9PLBgjH4A8TK6mMGkr+EMxuIstPrIAe0zv39jKDbmrr3EJdLLnewqbyd/Efn
	 WVIM9gJg6oDc3TlOe/SQwdDTFDENReUG74ohzfP7wYYIyEDZhGz6D2NESGQHg8DSsC
	 Ws2cnYhLdFyj7okegiToWO8MeaHuZa3JFgyejA3e48MKP1C2ut5q4GG/OBG9gCq6An
	 rYRMxc2k+sejMuyoN8MR89aqGEkq9fq/34TjQSTiLXQ0VbAQUrYNckg6S4iId4qL7p
	 AoDsWa4d18n4A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C323380AAE1;
	Thu, 10 Dec 2026 07:58:16 +0000 (UTC)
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
 <179688949503.2901370.6614156470090532584.git-patchwork-housekeeping@kernel.org>
Date: Thu, 10 Dec 2026 07:58:15 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: MAINTAINERS: Drop redundant spi list from drivers (2026-12-10T07:14:02)
  Superseding: [v1] spi: MAINTAINERS: Drop redundant spi list from drivers (2026-12-07T03:05:24):
    spi: MAINTAINERS: Drop redundant spi list from drivers

Checked 267 series in 2.92 seconds.
This project currently has 17378 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

