Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431734;
	b=Yo9XYIAvXvom8KRF2DsFXgJm1j98J4FlfaJuK+aWc+4lSnUdBz993mqNFWfIg4MSIph3
	 DEzYxyrZcPBO/4OHg98X21jewI5olMQBOQeokQRC2ClF7PT8EQBbdnpY00ZbSHR1U0gKP
	 Hm1Q2IKDq7gOgXQS1IKgvWdppUirVIbxea68xANRfIb20NbVHYXPGSPFU+teuJPK+VgGI
	 WfZTAsmydCiSpRFzi5HX3v/C7qifqTiBadZm+Nxwd+fL1th8BffsghJBXraK0bD+lEb/B
	 OvcX8KVrsoxyLQxsQxFNySYYFwEiupERvstXzIDAvMRY/zM2VLaKHjTaUpUU+Mfg9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431734;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZVeUaQT+8Drx1iz8DBmp0ricx3UNkwDcjRs86OM6gc=;
	b=4fho1ElnK97df75DR6cmN1ZxdL41OR6jmkOuOne/ZboHR5VlWvGyXCY/xYM2AVbpzHUO
	 4DOtLHVoVmTJJWnMXaqoa0tQLuE66oWrAvvP3Q5hlaueZBUwWIgxH42BW+FEi/jUgi90y
	 kVSVHqQtRIdqnnrFyX0tMCjK/38tD1wqFFNsRG8Ll76JVigyMuVosA4kT0HXpmYmeUvwQ
	 fT1ZEUkvvtSlRv7nJx28J2SVbsAQhhYTd5oE7MdEzgjs/Zudg0VfHyouu9rwdV+6rgqr7
	 OMzc3JYqN/ndcsZWSvDZVQGMp181knJeLbKYfEjshtulPXDl8u+LHDe7D/rHsYpvhMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IPgEiSzR;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85354606A322;
	Sat,  5 Dec 2026 00:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85354606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IPgEiSzR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796431727; bh=/ZVeUaQT+8Drx1iz8DBmp0ricx3UNkwDcjRs86OM6gc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IPgEiSzRoIOX2okyD59+jbX4M43Xn70pGu7HveMUZvxm/ujAQwGAngURIieMNHvlH
	 fsSYgS90usqdIEGWaaPFrKIGm3EkijP/1eb3gAiAudhSipHZ75URGxut8ny7vuifsS
	 IkjogsX/1+7r+si+ZaEkYO1mYk0q+L03fSFTL3t4=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id C2C8D0D7; Sat, 05 Dec 2026 08:48:44 +0800
X-QQ-mid: xmsmtpt1796431724tjmb61sw9
Message-ID: <tencent_9BE7B198CA373629E0AE898D4E0CB9A7490A@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUAZn9U2mBpm8JjsdGdyLnRy4LHuF1nEzDZM6pdqUMlXIExYWsuY/
	 DqATPC+W0SsF+1XFjnT6moSwv3PRrfV3EZSZOY/gtjM6PdOw/7I+MWszYaj58wqRVYgYwuK+StAM
	 osIuzeADuwRVtQSrsDkPxTSj/1lO7RlBK6J7tTaDyeFRBcNIvVOyYJkJx30xingqeomCQKQbc3Zu
	 5gT0nRwT4FMAIz1l9xe9nD7ez7DNgFKxYuxm7qIHU70jBaOEzS8ydM+RgJTlfuWoofAjoycoLyYm
	 f5kozlI1AjAPp6pKKEEc1EkgZ0aFBdtlFqkqXutSZP+TdI0Ci996lCJEH5NGs6BsjX9nmcM0SHDw
	 ZDeFHH8ghn2U6sSPDRKsAQuMSvfBhNA9LyVN1ZfNGsqVrwFWaUH5EMf+q9jjNk3h4U51OuFRAnUw
	 jWxs6jMdAC0asYUlSfs1yaIxpE/b+VPwgFcz03/l0/05YMuHbxSCoYuoiNBiX9BawdjA9TphSyPK
	 rf/2Vn3uNnnkHYOCidrz+1cH9i/zQJdA/kMvR1c6aSOA4Z+nGhqrDjz9IMDceOCff7+tZnruC8b0
	 5UWY7iLEm1AUJim2oshjaTYoHz3tCq5gseSnI0vZJFj6oDFEikP61bnYbKJfnRoZv1OtShrs6YWB
	 AYejfm+1ZLuhfKaTvJjskdz9vvyyUyaih02UkjHQD+kixlfqkWJql5y0i69CAi/YoT400LspePj0
	 srxFzzLHyg7GdsWBMP8Arh7ngR/Oj1DhIfg9eYcblqfuEU9/SW2swPzeLm4mmxp6H4ra/Imx+sfC
	 uYVPIl6s8APdXKqC54WO28Z4sSnhUdYZQGBNpx59Kr02xdxmwkAS0J13PtiRIMe8Pr077RPqoj8X
	 hWml2c1yFEpd3r+WaFxYRJU+5unI/ziaGuJ03oM/s1oXKqt/ZyLJ0K0SgRrdlHgZVGDyHXBzo9pk
	 WO/p/wQ3/cePDLq/DCbVahXLrYYFpG01AY6IEld3ZcllzI4szpEMEUnkZ4NTmzg9W0r2jH2kty/W
	 SoiKkWoQ9aGuRp1CKDQ9Or6/G+0do=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/3] rust: spi: add SPI driver abstractions
Date: Sat,  5 Dec 2026 08:48:44 +0800
X-OQ-MSGID: <20261205023000.100000-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com> <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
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

Hi Mark,

No substantive feedback from the Rust side so far - the series went
through 8 revisions addressing the design discussions from earlier
rounds (Transfer/transfer() mapping to spi_sync, driver-owned bounce
buffer), but apart from the automated review there hasn't been a human
review from rust-for-linux yet.

Thanks Danilo for agreeing to take a look from the driver core side.
Happy to iterate on whatever comes up.

Best regards,
Shuai

