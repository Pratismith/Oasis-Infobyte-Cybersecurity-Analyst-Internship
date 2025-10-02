# Research Report on Common Network Security Threats

## Denial-of-Service (DoS) Attack

### 1. Introduction

The modern globalized world makes the network availability essential to the organization, business, and individuals. This dependency however makes the networks susceptible to attacks aimed at disruption of service. The Denial of Service (DoS) is one of the most widespread and devastating forms of cyber-attacks.

A DoS attack is an attack made by flooding a computer system, network or service to its target users, that is, slowing it down or entirely stopping its operation.

Which are some of the historically important DoS attacks?

In the past, DoS attacks were commonly based on security weaknesses found in the network, software and hardware design. Such attacks are no longer so common because DDoS attacks are more disruptive and can be developed comparably simply using the available tools. As a matter of fact, the majority of DoS attacks can be transformed into DDoS attacks as well.


### Some of the more typical historic DoS attacks are:

- **Smurf attack** - a DoS attack that has been used previously where a malicious actor employs the broadcast address of the vulnerable network by sending spoofed packets, which causes a target IP address to be flooded.
- **Ping flood** - this is a basic denial-of-service attack, which involves flooding a target with ICMP (ping) packets. Denial-of-service can take place by flooding a target with a larger number of pings than it can effectively handle. A DDoS attack can also be done using this attack.
- **Ping of Death** - a ping of death attack is frequently also called a ping flood attack, but it is a type of attack that is used to cause a malformed packet to be transmitted to a vulnerable machine and this leads to harmful effects on the system, like a crash.

### 2. Objectives

This research report aims to:

- Explain the concept and working of Denial of Service (DoS) attacks.
- Classify and describe different types of DoS attacks with examples.
- Analyse the risks and impacts associated with DoS attacks on systems and organisations.
- Present real-world incidents of DoS and DDoS attacks in India and worldwide.
- Discuss possible defence and mitigation strategies to prevent or reduce the impact of such attacks.
- Highlight the importance of proactive cyber security measures to ensure availability of digital services.

### 3. What and How?

Denial of service (DoS) attack works by bombarding a target system with excessive number of requests, which use scarce resources of that system like CPU load, memory, and network bandwidth. Excessive load on the target system leads to a situation where it cannot handle genuine user requests thus causing disruption of service or rendering the target system unavailable.

A DoS attack typically works this way: an attacker creates so much traffic or resource requests that it overwhelms the target and prevents it to serve its legitimate users. A DoS attack can be caused by one attacking system. Nevertheless, more often than not, attackers operate a botnet of compromised systems to attack through a Distributed Denial of Service (DDoS).

Since the attack traffic has numerous diverse origins at once, DDoS attacks are far harder to notice, prevent, or track, and are therefore much more destructive than one-source DoS attacks.

### 4. Difference between DDoS and DoS attack:

The only difference between DDoS (distributed denial-of-service attack) and DoS (denial-of-service attack) is the quantity of connections used to carry out the attack. Certain DoS attacks, like low and slow attacks like Slowloris, derive their strengths in the simplicity and low requirements to make them effective.


DoS only uses one connection, whereas a DDoS attack uses numerous sources of attack traffic, frequently presented as a botnet. In most respects, most of the attacks are essentially the same and can be launched with the help of one or several additional sources of malice traffic.

### 5. Types of DoS Attacks

After understanding how DoS attacks operate, it is important to examine their different categories. Denial of Service (DoS) attacks can be broadly classified into three main categories based on their attack method and the type of resources they target.

These categories are:

- **Volume-based attacks**
- **Protocol-based attacks**
- **Application layer attacks.**

#### Volume-Based Attacks:

Volume based attacks are meant to use the bandwidth of the target network or server. This is done by flooding the target system with very massive quantities of traffic. In case the network connection gets flooded with spam, other users cannot use the service leading to a denial of service.

Common examples are:

- **UDP Flood**: This sends a huge amount of UDP packets to random ports of a target system. The system reacts by sending ICMP packets with the destination unreachable messages which not only uses network bandwidth but also processing power.
- **ICMP (Ping) Flood**: ICMP Echo Request (ping) packets are sent in large numbers to the target. When the target tries to answer every request, then it is overloaded and can no longer answer legitimate traffic.
- **Ping of Death**: Sends packets with malformations or excess size which can cause a crash or freezing of the target system.

*(Significant feature: Bits per second (bps) because the attack is aimed at flooding the network bandwidth.)*

#### Protocol-Based Attacks:

Protocol-based attacks (also known as state-exhaustion attacks) are attacks that take advantage of flaws in network protocols to consummate the resources of servers, firewalls, or load balancers. They issue malformed, partial or spoofed packets which consume the target huge resources to process and ultimately causing service disruption.

Common examples are:

- **SYN Flood**: Uses the TCP three way handshake to flood the system with SYN requests but does not complete the handshake. The target system provides resources of each of the connections and eventually exhausts the number of available connections.
- **Smurf Attack**: Makes ICMP Echo Requests to a broadcast address of a network with a spoofed IP of the target. Everything connected to the network replies to the victim, and it floods the victim with replies.
- **Fragmented Packet Attack**: Uses fragmented packets which need to be reassembled, which occupy CPU and memory resources on the target.

*(Significant feature: The metric unit used is packets per second (pps), since the attack concentrates on depleting the resources of network devices.)*

#### Application Layer Attacks:

The most advanced and hidden type of DoS attacks is application layer attacks. They do not flood the network; instead, they attack particular applications or services (such as web servers, DNS servers or databases). They make what may seem to be valid requests but at a rate or pattern that makes the application to use all of its available resources.

Common examples include:

- **HTTP Flood**: Uses a massive amount of HTTP GET or POST requests to a web server until it is overwhelmed to the point of blocking out legitimate users.
- **Slowloris Attack**: This is used to create several connections to the target and transmit slow partial header data in them until the server exhausts the number of connections it can serve.
- **DNS Query Flood**: Floods a DNS server with multiple DNS lookup requests to flood the server and render domain name resolution useless.

*(Significant feature: It is measured by the number of requests per second (rps), because the attack aims at overloading application-level resources.)*

### 6. Impacts of DoS Attacks:

DoS attacks are capable of inflicting a lot of damage on individuals, businesses, and government organizations. Common impacts include:

- **Service Unavailability**: Appropriate users cannot access web sites, programs or services.
- **Financial Losses**: Loss of revenue with regards to the e-commerce and online service companies is a consequence of downtime.
- **Damage to reputation**: It is well known that customers lose trust with organizations that frequently experience outages or have long outages.
- **Operational Disruption**: It can disrupt essential processes such as the banking transactions, healthcare services, and communication systems.
- **Security Diversion**: DoS attacks are also employed as a side show to distract security teams as another breach (such as data theft) occurs.

### 7. Mitigation and Preventative Measures.

Although DoS attacks cannot be completely prevented, their effects may be minimized significantly with the help of layered defence approaches:

#### Network-Level Defences:

- **Firewalls and Intrusion Prevention Systems (IPS)**: Choose the suspicious or reported attacks.
- **Rate Limiting**: It is a limitation that restricts the amount of requests within a given time frame per IP.
- **Blackholing and Sinkholing**: These methods direct the malicious traffic on to the null routes or safe areas to avoid reaching the destination.

#### Infrastructure Resilience:

- **Load Balancing**: It distributes traffic that comes in such a way that no single point is overloaded.
- **Content Delivery Networks (CDNs)**: Take advantage of distributed edge servers with the aim of absorbing and filtering large volumes of traffic.
- **Scalable Cloud Infrastructure**: Enables resources to be online on-demand in the case of a sudden spike of traffic.

#### Having Insight and Readiness:

- **Traffic Monitoring Tools**: Identify suspicious patterns or outliers at their early stages.
- **DDoS Protection Services**: The third-party is DDoS mitigation services, such as Cloudflare, Akamai, or AWS Shield.
- **Incident Response Planning**: This is achieved by having a predefined process and trained personnel in order to reduce losses in time in case of an attack.

### 8. Real-World Examples:

- **G20 summit portal (2023)**: The dedicated website for India’s G20 Summit was targeted by a large-scale bot / DDoS attack. At its peak, it saw about 16 lakh (1.6 million) bot attacks per minute.
- **Attack on UIDAI / POWERGRID**: The official website of POWERGRID (a core public sector enterprise managing India’s power transmission) was attacked via NTP reflection amplification for about 31 mins. Similarly, UIDAI (Aadhaar authority) website has been attacked.
- **Attack on Ministry of Defence Website, PMO, PIB**: Recent incidents saw the MOD (Ministry of Defence) website, Press Information Bureau (PIB), Prime Minister’s Office (PMO) among others suffer DDoS attacks using “reflection amplification” methods (NTP, DNS etc.). Some attacks lasted multiple hours.
- **GitHub (2018)**: Became the victim of the biggest DDoS attack in history with the highest 1.35 Tbps showing an amplified traffic with a misconfigured Memcached server. It had a brief outage before mitigation systems came back online.
- **Dyn DNS (2016)**: Dyn DNS was attacked in November 2016 by the Mirai botnet, which commanded thousands of compromised IoT devices to create enormous amounts of DNS traffic. The attack interfered with the accessibility of major web sites such as Twitter, Netflix, and Reddit in the U.S. and Europe.
- **Estonia (2007)**: Suffered a spate of politically-driven DDoS attacks on government, banking, and media web sites and was left without a functional digital infrastructure weeks later.

## Man-in-the-Middle (MITM) Attacks

### 1. Introduction:

Man-in-the-Middle (MITM) attack is a severe type of cyberattack when an attacker covertly monitors and potentially modifies the communication between two parties that may think that they are communicating with one another. The attacker stands in between the sender and the receiver and he or she is, therefore, able to eavesdrop/ steal sensitive information or alter information being transferred between the receiver and the sender. Such an attack undermines confidentiality as well as integrity of data and is not always recognized by the victims.



### 2. How MITM Attacks Work:

MitM attack normally starts when an attacker assumes a platform between the victim and the authorized server or system. This may occur using various methods like ARP spoofing at local networks, DNS spoofing to divert traffic or otherwise by installing rogue Wi-Fi hotspots that can deceive users into connection. When the attacker is in the middle of the communication channel, he or she intercepts the traffic and is able to decipher it (in case of weak encryption) and read or modify the traffic and send it back to the intended recipient.

Since both parties may seem normal in the communication process, MITM attacks can be invisible to the users and can go on for some time before it is detected.

### 3. Types of MITM Attacks:

- **ARP Spoofing / ARP Cache Poisoning**: Sends spoofed ARP messages to associate the MAC address of the attacker with the IP address of another computer on the network, causing the network to poison the ARP cache.
- **DNS Spoofing / DNS Hijacking**: Manipulation of DNS records to redirect users to bad sites rather than good ones.
- **Rogue Wi-Fi Hotspots**: This is the practice of establishing rogue Wi-Fi networks that appear as legitimate and intercepting all information that is passing via the network.
- **SSL Stripping**: HTTPS connections can be downgraded to unsecured HTTP by applying the technique of downgrading to strip the messages sent, resulting in the attacker being able to decipher the login credentials or payment information.
- **Session Hijacking / Email Interception**: Hacking into or altering active sessions or email transmissions to extract information or insert malicious or bogus (e.g. fake bank accounts) information.

### 4. Impacts of MITM Attacks

MITM attacks may be highly harmful to individuals and organisations. They may translate into monetary losses when intruders steal and falsify payment or banking data. They are capable of stealing credentials and gaining unauthorised access to an internal network or account. They can cause manipulation of data or disrupt the service, causing harm to operations and system integrity.

Moreover, reputational losses and legal penalties may be imposed on the victims in case of the leakage of confidential information. These are usually noisy attacks, hard to notice and therefore their effects become more harmful and extended.

### 5. Real-World Examples

- **Pune Engineering Firm (India, 2025)**: Attackers have been intercepting an email discussion between one of the Pune-based engineering companies and a foreign supplier, actually modifying the bank information printed on the invoice. The company issued [?]2.35 crore in cash to the account of the attacker.
- **BEC attacks globally**: Multinational companies have lost millions of dollars, where attackers took advantage of MITM techniques to intercept emails and make secret modifications to the bank account details in invoices.
- **Rogue Wi-Fi Attacks in open areas**: MITM attacks have been successfully manifested several times by security researchers who installed rogue Wi-Fi routers in airports or cafes, and used them to harvest logins of unsuspecting users.

### 6. Mitigation and Preventive Measures:

A multi-layered approach of implementing technical, network security and user awareness is required to prevent MITM attacks.

These are some of the strategies that were found to be effective:

- **Strong Encryption**: Implement TLS 1.2/1.3 and HTTPS using HSTS so as to stop any SSL stripping attack.
- **Safe Networks**: Dynamic ARP Check: ARP spoofing should be prevented with switching port security and ARP dynamic inspection.
- **Secure DNS Infrastructure**: deploy DNSSEC and trusted DNS resolvers in order to block DNS tampering.
- **Email Security**: Implement DMARC, DKIM and SPF to avoid email spoofing and spoiling.
- **Verification Procedures**: Check any changes (banking/payment details) with a second communication channel (which is a sure one, i.e. phone call to a confirmed number).
- **IDS/IPS**: Implement monitoring tools in order to identify suspicious traffic patterns or certificate anomaly or unexpected routing changes.
- **User Awareness**: Educate staff members not to use untrusted public Wi-Fi as well as to report suspicious prompts or security warnings.

MITM attacks are very secretive and harmful in sense that they may be invisible as they sneak and steal data or money. With the help of encryption, authentication, network defences, and user education, organisations can significantly decrease their exposure to such attacks.

## Spoofing Attacks

### 1. Introduction:

Spoofing refers to a form of cyberattack whereby an attacker impersonates an authoritative figure by falsifying data or identity details in a bid to swindle victims. The attacker impersonates another user, system, or other organisation as a way of obtaining unauthorised access to information, data theft, or deceiving the target to do something, e.g. transfer money or provide login details. One of the most widespread methods of cybercrime is spoofing, which is a trick that relies on the principle of trust, which is the basis of the majority of digital communications and authentication systems.

### 2. How Spoofing Attacks Work

In most of the spoofing attacks, the attacker involves themselves in an act of designing a message, call, or network packet that looks as though it was sent by a legitimate and trusted source. Since the users and systems tend to trust the use of identifying information such as email addresses, phone numbers, IP addresses, or domain names to determine the authenticity, it can be easily compromised to deceive the users.

To illustrate, an intruder may send email that seems to be written by a familiar supplier, and ask him or her to make an immediate payment to a new account. The victim thought that the message is genuine, and he/she sends money to the account of the attacker. Likewise, the caller ID spoofing allows attackers to use phone calls that would appear as government helplines or police numbers to intimidate the victim into providing sensitive information or OTPs. IP spoofing enables attackers to conceal their own identity by modifying the source IP address of packets typically employed in large scale DDoS attacks. DNS spoofing or pharming is the attempt to spoil DNS entries to send users to a counterfeit site that appears to be the same as the original site to obtain their user name and password information.

### 3. Types of Spoofing Attacks

The most typical types of spoofing include:

- **Email Spoofing**: Sending the emails with the spoofed address of the sender to lure victims in clicking phishing links or sending funds.
- **Caller ID Spoofing (Vishing)**: Hiding the number of the caller to assume the role of trusted authorities that may include banks or police.
- **SMS/OTP Spoofing**: Indoctrinating SIM cards or counterfeiting SMS sender IDs to snatch one-time passwords to open accounts.
- **IP Spoofing**: The attacker alters the IP address of the packet being sent to conceal his own identity or to circumvent IP-based access control mechanisms.
- **DNS Spoofing / Pharming**: Through altering of DNS entries, attackers redirect users to counterfeit websites.

### 4. Impacts of Spoofing Attacks:

Attacks of spoofing may have disastrous financial, functional, and reputation effects. Users can lose money by transferring money to accounts controlled by attackers without realizing this with the help of spoofed messages or emails. Credential theft and account takeovers may be the result of spoofing when the victim shares his or her login information with the scammers or attackers capture the OTPs.

In other instances, spoofing of the caller ID has been applied with extortion scam, where criminals have posed as top police officials in Assam and other states of India to seek money online. Largescale DDoS attacks which flood services and result in downtime have also been disguised using IP spoofing. Besides, reputational damage to organisations whose identities are spoofed may occur because customers lose trust once victims of fraud are defrauded using an identity of a trusted brand.

### 5. Real-World Examples

- **Assam Caller ID Spoofing Case**: Hackers used a spoofed mobile number of a Superintendent of Police (SP) to blackmail and steal money of their victims. The culprits were subsequently apprehended, and the attack demonstrates the ease with which it is possible to use caller ID spoofing to act as an authoritative figure.
- **Pune Business Email Spoofing Incident (India)**: Hackers spoofed the email address of a foreign vendor, who in turn sent fraudulent invoices with changed bank details and the company deposited huge amounts in the account of the attacker.
- **Global DNS Spoofing Campaigns**: These are large scale campaigns that have compromised DNS records with users redirected to counterfeit login pages, leading to mass credential theft.

### 6. Mitigation and Preventive Measures:

A combination of authentication technologies, network security practices, and user awareness programmes can be used successfully to mitigate spoofering attacks.

Some key measures include:

- **Authentication of emails**: Implementing SPF, DKIM and DMARC to check email senders and prevent forged emails.
- **Multi-Factor Authentication**: MFA our passwords to make sure your account cannot be accessed with stolen passwords.
- **Confirmation of Financial Transactions**: Establishation of Financial Transactions Confirm the changes occurring to the banking or payment information via a second reliable channel of communication (phone calls to trusted contacts).
- **Telecom and SIM Security**: Collaborate with telecom operators to enhance SIM porting procedures and identify such activities like caller ID spoofing or SIM swapping.
- **Domain Protection and DNS**: DNSSEC can be used to secure domain records and it is recommended to register similar domains to avoid typosquatting.
- **Network Filtering**: Use egress filtering (BCP 38) to stop a packet with a spoofed IP address.
- **User Awareness**: Stabilize frequent security awareness training and phishing exercises to assist users to identify suspicious messages, calls, or sites.

The spoofing attacks are based on the human trust and the technical weaknesses to engage in the fraud, theft of information as well as interfering with the services. Through the integration of effective authentication schemes, network based controls, transaction acceptance policies, and ongoing user training, organisations can significantly minimize their vulnerability to the spoofing attacks, and safeguard their systems as well as their users against these attacks.