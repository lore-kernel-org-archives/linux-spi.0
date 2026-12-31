Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.151.28.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693132;
	b=ycLoExnV5QuewCwqPMMd8wJclxA0ZV9XyKIVRDsh/Shmf5kDESG5venuBnubpklVjeUP
	 0aHnvlLU9wfnldgJoJwtSD9UWYldq1AJheJif43rTeXkDPVAhpK3xZQFJjCRb9u0XtCIC
	 qjgZS5lhrQvS/2o/0mdM4SXvymjBXvIBVndrEB0r++RFMnIk7kfO0kvTTh0TrcM5FfrjL
	 F93SUDHpiDgCSVRg1NMRoh69aN2+MZqgQDQ83ypGilZpnGbRVEdUzMbdl5W9/YqNHupXx
	 TPQAZxGtYiHJXsuXwjUwXxtfYmZddCNRSFWucoMDPye+t45DpgPzfTQwMyXA5VdrJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693132;
	h=DMARC-Filter:Received:Received:From:To:Subject:List-Unsubscribe:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Message-Id:Date:
	 X-Authenticated-Sender:X-Scan-Signature;
	bh=KplxSSHpd3nBMjGuBUUU4lJr/oDhp+IsIyK3ocA1HGg=;
	b=p8zpPldrSrh4R29DmMrUptCaKNZIZUK2n5adZZQLNMm2P3860VDxZ+bkaa9FvpZOYev2
	 wZ2aRYVm+R8hoyrB5pyz08FF1Nl4RjA/T31BAYsEiq+bt4P5esaXpTbxX5qt8PjYAjQu1
	 xWA/JAseOrLjAr0Kk5VvDseMQ5hX/WuTzG/oG8lr17iJixEfKTPFo30dA8mpwy3/e0zZU
	 ohEBd+Kjb5goEEPY9m+yB/d3vNAoLVtO/X4HwdoVRMDAtbDU1uDSsOMkKCN/3Qvncd4vb
	 f0YsxWHrM4MqPihUBqoijM+UZlccPucUPHVdxHwGZcI0U1IHozSamSQczl+v8yM/TGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ccgeeks.info;
	spf=pass smtp.mailfrom=ccgeeks.info;
	arc=none smtp.remote-ip=185.151.28.65
Received: from relay1.stackmail.com (relay1.stackmail.com [185.151.28.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63691606A31F
	for <linux-spi@vger.kernel.org>; Thu, 31 Dec 2026 04:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63691606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ccgeeks.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ccgeeks.info
Received: from smtp1.mail.stackcp.net ([10.4.12.32] helo=smtp1.lhr.stackcp.net)
	by relay1.stackmail.com with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.4)
	(envelope-from <diane@ccgeeks.info>)
	id 1xj8FP-000000072Rt-1PWv
	for linux-spi@vger.kernel.org;
	Thu, 31 Dec 2026 04:58:43 +0000
Received: from [49.207.147.66] (helo=[192.168.68.101])
	by smtp1.lhr.stackcp.net with esmtpa (Exim 4.100.4)
	(envelope-from <diane@ccgeeks.info>)
	id 1xj8FP-0000000FIAh-06aY
	for linux-spi@vger.kernel.org;
	Thu, 31 Dec 2026 04:58:43 +0000
From: Diane <diane@ccgeeks.info>
To: linux-spi@vger.kernel.org
Subject: Attendees Details Available - Mwc Shanghai
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <E1xj8FP-0000000FIAh-06aY@smtp1.lhr.stackcp.net>
Date: Thu, 31 Dec 2026 04:58:43 +0000
X-Authenticated-Sender: diane@ccgeeks.info
X-Scan-Signature: 69ed9143937b730ea081f496f1212133

Hi Vger Team,

I hope you're doing well.

We have the complete attendee list from MWC SHANGHAI ready. It includes compa=
ny names, contact names, job titles, email addresses, phone numbers, company =
addresses, websites and industry segments.

Companies Included: Telecommunications, Mobile Technology, Wireless Networks,=
 Smartphones, Digital Services
Job Titles Included: Telecom CEOs, CTOs, Network Directors, Product Directors=
, Innovation Executives

If you're looking to reach decision-makers from this event, I'd be happy to s=
hare a short sample so you can check the fit first.

Would you like me to send it over?

Regards
Diane

To stop receiving these messages, reply with =E2=80=9Cunsubscribe=E2=80=9D.
