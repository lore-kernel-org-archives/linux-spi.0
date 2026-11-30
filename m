Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053575;
	b=qAZvUUGjJCJlzJPN4ExjG/UJ0LVH8Hj21fOyzkWhp9J2S1LVVaRUWKN59sEwmx6qLTXk
	 EkrPnrP67VIW8iJk9Bv1012nYFeoCT/Ey1KFFaJXa3R+AHxt5vQ9GdZjD/ZZBZpEc2imv
	 2vmaCFG9+kxNlexWqBZCMqFVvGMoY8I1LebMUBwrg88/x60CXfxvSAjjrCxX0tIcQtFmV
	 ZENAKigNN21nP5m+Dp0o3FYKfJVEx6SMp24sodbeoly38AHFU2gc0mlEK3QHoZnstgZPg
	 Z5MWenr6scnxIj6xCCJj3ZowTwxsY4CXwfX70/V7zRY0xmIbCjVLkSf/PZWIzqHMHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053575;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=VCqTHuyeGFj3UXRzlO8+Z8QlXVXjmh35uT32r1iU9Uk=;
	b=PRtC+qAwllUUnImn3RHf9gp+UImDXNRTDo7O/YpqjVQTSwVO5tpuP3Ctuq0vr6vFBFVQ
	 +HWE93yEjbRe97yGmu/tJP4viVFaudYneygwViw5MelHv5gKoTxkZzbk83bS+/aYU7tXc
	 O7xTnlIiC+eJaJ0nH+lhPyQM2gZozAM7ZLyEchEnpN4tqxkr7Dnw3qGdiaGpFRENjnRsZ
	 O6OKx6wxQMruqsbjIkicKc2ldI7Xivjc0l/bxbWVs674A8l0leRCAjQ5tDKOZyuG8+08q
	 iqBzGaRYJYnPMevU3VGeN2He7grhjJa57Qv7b9TAhwa6x2nPZPTDOD/z3k3X0mIIaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bh7Zg91b;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EC0606A31C;
	Mon, 30 Nov 2026 15:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EC0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bh7Zg91b
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3C0B64E4181E;
	Mon, 30 Nov 2026 15:46:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0925E6007C;
	Mon, 30 Nov 2026 15:46:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C896511EA0348;
	Mon, 30 Nov 2026 16:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796053572; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VCqTHuyeGFj3UXRzlO8+Z8QlXVXjmh35uT32r1iU9Uk=;
	b=Bh7Zg91bGb/zT+tspt4mOp1oBWvBfcX/SOdSAi/uEe+CrhoJrunv7+1ZhT/v04ZWztvjZk
	fIZuPkTaN+aO88PL47MZ3bqb3W7tA+el+uCZ7tLik7e99Gifs4pr1h9bXxvKJsqHgllnfB
	e40MNypvd0XAKyZ7vTZa6WBXnfnwTyEefQoccj1wQ3Rc6l689uj1M7bCWbcR9w42IGdXUk
	bHLyxFjMPsadCx6QIU9+fB1BDLfJZ1C9yfVL13mL+9DQ0RwS6ARrTVJXZ02XULxKUGSrjf
	Eewlxi/2+dricX1IlIiYNhwll5ddIfIz8hOwL0QFGD/dFmIbs8zFsOE9p7gn5A==
Message-ID: <14d3c4414a0dba50ae747936ff65e6dd76bc1cd6.camel@bootlin.com>
Subject: Re: [PATCH v6 0/1] spi: cadence-xspi: Fixes and ACPI changes
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, Bharat Bhushan
 <bbhushan2@marvell.com>,  Sunil Kovvuri Goutham	 <sgoutham@marvell.com>,
 Tanmay Jagdale <tanmay@marvell.com>, Jisheng Zhang	 <jszhang@kernel.org>,
 George Cherian <gcherian@marvell.com>, Witold Sadowski	
 <wsadowski@marvell.com>
Date: Mon, 30 Nov 2026 16:46:05 +0100
In-Reply-To: <ff6d6dde-65d8-4673-82ab-020e4cdea50f@sirena.org.uk>
References: <20261127160759.249979-1-paul.cercueil@bootlin.com>
	 <ff6d6dde-65d8-4673-82ab-020e4cdea50f@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Mark,

Le vendredi 27 novembre 2026 =C3=A0 16:09 +0000, Mark Brown a =C3=A9crit=C2=
=A0:
> On Fri, Nov 27, 2026 at 05:07:58PM +0100, Paul Cercueil wrote:
> > Hi Mark,
> >=20
> > This v6 fixes the remaining patch of my "Fixes and ACPI changes"
> > patchset [1].
>=20
> Please don't send cover letters for single patches, if there is anything
> that needs saying put it in the changelog of the patch or after the ---
> if it's administrative stuff.=C2=A0 This reduces mail volume and ensures =
that=20
> any important information is recorded in the changelog rather than being
> lost.=20

ACK. That's what I do for one-patch series. This was a multi-patch series w=
here
all but one patches were accepted in the v5, so I wasn't sure what was the
policy there.

Cheers,
-Paul
