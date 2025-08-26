# Active-Directory-Domain-Services
Setting up Active Directory Domain Services with  Windows GUI &amp; PowerShell


Active Directory (AD) is a crucial directory service developed by Microsoft, used to manage users, computers, and resources within a network. Whether you’re setting up a home lab or learning IT in general, learning how to install and configure AD on a Windows Server is an important skill to have. This guide walks you through the process step-by-step using the graphical interface, eliminating the need for PowerShell, making it easy for beginners. We’ll set up a single domain controller in this article.

# What You’ll Need
- A computer running a Windows Server operating system (e.g., Windows Server 2016, 2019, or 2022).
- Administrative access to the server.
- A static IP address for the server (e.g., 192.168.50.99).
- Network connectivity for devices you want to join the domain.
- A few minutes of your time.

# Step 1: Prepare the Server
Before you install Active Directory, you must configure the server’s network settings to ensure it can communicate properly.

## Set a Static IP Address
1. Click the Start menu, type “Control Panel,” and open it.
   
2. Go to Network and Internet settings > Change adapter options.
   
3. Right-click your network adapter and click on Ethernet, then select Properties.
   
4. Select Internet Protocol Version 4 (TCP/IPv4) and click Properties.
 
5. Choose Use the following IP address and enter :
  - IP Address: e.g, 192.168.50.99 (according to your network IP configurations)
  - Subnet Mask: 255.255.255.0
  - Default Gateway: e.g, 192.168.50.1 (if you need internet; otherwise, leave blank)
    
6. For Preferred DNS Server, enter 127.0.0.1 (this points to the server itself, which will host DNS).
  
7. You can leave the Alternate DNS Server blank.
  
8. Click OK, then Close, and restart the server.



#### Change adapter options
![1_mYiTBoj7fNXalkXb9nMOaw](https://github.com/user-attachments/assets/2190985b-0f20-4a70-bcd6-2e6573423222)

#### Ethernet
![1_qygda8uPrr6V-JPrLuQGJg](https://github.com/user-attachments/assets/8a99d6ad-8f9e-4b34-9440-effbe4a39cf2)

#### Internet Protocol Version 4 (TCP/IPv4)
![1_S8yBCFAEFrSQnUMnyp9cIQ](https://github.com/user-attachments/assets/1e126692-d6c4-4eb0-bac3-3ce61ed95870)

#### Static IP setup
![1__EdTrGlT40yCvxP8i0vVCg](https://github.com/user-attachments/assets/a646710a-8cf1-4df7-94f5-5bdf0a7edde9)

Static IP Configuration matters here because it ensures the server is always reachable, and setting the DNS to 127.0.0.1 prepares it to host its own DNS service, which AD requires.

## Step 2: Install Active Directory Domain Services
The next step is to add the AD DS role to your server.

1. Open Server Manager from the Start menu (it usually opens automatically).

2. Click Manage in the top-right corner and select Add Roles and Features

3. In the wizard, click Next until you reach Installation Type, then select Role-based or feature-based installation and click Next.

4. Choose the local server (e.g., ADDCO1) and click Next.

5. On the Server Roles list, check Active Directory Domain Services, and click Add Features when prompted. Click Next.

6. Click through the Features and AD DS screens (no changes needed), then click Install.

7. Wait for the installation to finish, then click Close

   
#### Add roles and Features
![1_5MHcxSaZrQP-aK4aCK8_4w](https://github.com/user-attachments/assets/4b2f26a4-3404-4119-aa33-6e1223023322)

#### Role or feature-based installation.
![1_03-XhR0F1WwRwk_gby2cgg](https://github.com/user-attachments/assets/c34e4e7e-c3bd-40a8-85f8-1bd44de52702)

#### Select Server
![1_Wy2VdgmKDYCRCBS3q9c1DQ](https://github.com/user-attachments/assets/c3bd7a4a-c159-4b63-844b-1581674426fd)

#### Server Roles
![1_dmkFEiZ5CCkhlEAxKte8UQ](https://github.com/user-attachments/assets/bfa60b39-0405-4a8c-b2e9-75bba4873d28)

#### Add Features
![1_F6tfqXB_GTzn5Uzb3-lyvg](https://github.com/user-attachments/assets/addc2fa6-bc63-41e2-a409-59861d333b0e)

#### Installation
![1_f3azT-pZGiqfHrr1HTKL8Q](https://github.com/user-attachments/assets/06f98f28-555b-4023-862d-e532ac574263)

You’ve successfully added the AD DS role, which includes the tools to manage your directory service. The next step is to make the server a domain controller.

## Step 3: Promote the Server to a Domain Controller

1. After installation is complete, a warning sign will appear in Server Manager. You are to click it and select Promote this server to a domain controller.

2. In the Active Directory Domain Services Configuration Wizard:
   - Select Add a new forest and click Next.
   - Enter Homelab. local as the Root Domain Name(or your preferred domain name) and click Next.
   - Choose the Forest Functional Level and Domain Functional Level (e.g., Windows Server 2016 or the version you’re using) and click Next.
   - Set a Directory Services Restore Mode (DSRM) Password and confirm it. This is a recovery password, so make it strong. Click Next.
   - The wizard will detect that DNS is needed and offer to install it. Click Next to accept.
   - Leave the NetBIOS Domain Name as it is (or adjust if needed) and click Next.
   - Accept the default paths for AD databases and click Next.
   - Review your selections and click Next again.
     
3. The Prerequisites Check will run. If there are no errors (ignore warnings), click Install. The server will automatically reboot after the promotion is complete.

Promoting the server creates a new AD forest and domain (homelab.local), installs DNS, and makes that device the domain controller. The reboot finalises the changes.


#### Feature Installation
![1_sWI7zzePIl0ynEVgDO2IrQ](https://github.com/user-attachments/assets/0944abeb-ae2e-4409-92d4-ce2b819f8cc3)

#### Enter Root Domain name
![1_4L9uRTvFkHBLiqfbhNAwkQ](https://github.com/user-attachments/assets/18a3f8cf-d159-4642-947a-4c44a2141811)

#### Specify PATH
![1_yxz-ZROorsB7uQE-lCJ_4Q](https://github.com/user-attachments/assets/36e90f4f-7e40-47f8-96c5-d9055ffb65f5)

#### Prerequisites check and installation
![1_4O-BLFfi05YdSB9Gc0Exdw](https://github.com/user-attachments/assets/117cec4e-a50c-4198-96f9-0fd05db9cb83)



## Step 4: Verify the Installation
Ensure everything is working as expected.

1. Log back into the server after the reboot using the domain admin account (e.g., homelab.local\Administrator with the password you set).

2. Open Server Manager again and check that the domain name (e.g, homelab.local) appears in the top-left corner.

3. Open Active Directory Users and Computers, click Tools in the Server Manager top menu, and select Active Directory Users and Computers.

4. Expand the tree to view the domain homelab.local, which should contain default containers such as Users and Computers.

5. Open a Command Prompt and type nslookup homelab. local (Or your specified domain name). It should return 192.168.50.99 or your specified IP, confirming the DNS is working. (You can also try to ping your root domain name as well.)
   

#### Admin login
![1_njWi6xO9TbDoUAo7va40LQ](https://github.com/user-attachments/assets/6a95b16a-7297-4592-a63b-2e959b9e1f86)


#### Use the ping and nslookup commands with your domain name as the argument.
![1_yEUa5xPXV_onSj-kiVLV0A](https://github.com/user-attachments/assets/9a70c232-71ac-40f8-aed4-7d15f508a150)


This step ensures the domain is active, DNS is resolving correctly, and you can manage AD objects.

## Step 5: Configure a Domain-Joined Device
Now, let’s add a device (e.g., your workstation) to the domain.

1. Set Up the Device’s Network

2. On the device, open the Control Panel, then navigate to Network and Internet settings > Change adapter settings.

3. Right-click the network adapter and select Properties.

4. Select Internet Protocol Version 4 (TCP/IPv4) and click Properties.
  - Choose Use the following IP address and enter your network IP configurations. E.g.
  - IP Address: 192.168.50.11 (or another unused IP in the same range)
  - Subnet Mask: 255.255.255.0
  - Default Gateway: 192.168.50.1 (if needed for the internet)
  - Preferred DNS Server: 192.168.50.99 ( This will be the IP Address of the device hosting Active Directory Domain Services)
  - Alternate DNS Server: (leave blank)
  - Click OK, then Close, and restart the device if prompted.
  - Open a Command Prompt and type nslookup homelab.local. It should return 192.168.50.99.

#### Device Network Configurations
![1_8XEcKP7za0uD3IrUm0Cbcw](https://github.com/user-attachments/assets/e7e1ef8a-9de8-4e51-894d-39eaab9ce122)


## Join the Domain
1. On the device, go to Settings > System > About > Advanced system settings > Computer Name > Change.

2. Select Domain, type your specific domain (homelab), and click OK.

3. Enter the domain admin credentials (e.g., homelab.local\Administrator and the password) when prompted.

4. Click OK, then Close, and restart the device when asked.

5. The device is now part of your domain, allowing centralized management.

#### To change its domain
![1_LrEET0CuVZ1kdBAugO2tZw](https://github.com/user-attachments/assets/5d724e94-48e2-4c37-89ec-15866559a9f7)
![1_g4N-8usUh6WeeA7XNjPvKQ](https://github.com/user-attachments/assets/0b72c389-a736-4ed4-96fa-2dd1dfe4182d)

#### Enter DOMAIN/Administrator credentials
![1_Ve70NwHrso19S7Vr5ZauHw](https://github.com/user-attachments/assets/a367a712-ad54-4a79-9e70-b484c3cc7269)

#### Joined the domain successfully
![1_mCeT_tAR45JhI62O_3RTrA](https://github.com/user-attachments/assets/2e204113-a9fc-4244-9895-7b9265889db3)

Once the device is back on, you should see an option for other users which shows your device is in the domain.

## Step 6: Create Organizational Unit and User Accounts
1. Open Active Directory Users and Computers on ADDCO1.

2. Right-click on your domain, select New > Organizational unit.

3. Create a unit. E.g., IT or HR, and save.

4. Right-click on the unit you have just created, enter details for a user (e.g., Full Name: “Jonathan Doe”, User logon name: Jonathan).

5. Set a password (e.g., P@ssw0rd123!), uncheck User must change password at next logon (optional), and click Next, then Finish.

6. To create a group, right-click the Users container, select New > Group, name it (e.g., IT_Staff), set Group scope to Global, and click OK.

7. Double-click the IT_Staff group, go to the Members tab, click Add, type Jonathan, and click OK to add the user.

## Test the User
1. Log in to the domain-joined device with Jonathan and the password.
   
2. If successful, the user is active!

#### Create Users
![1_zLE2DmrlHizMd5J0xdPxZg](https://github.com/user-attachments/assets/07de5d3b-3f3c-413e-b211-a9d3c89bf6b3)

#### Create Organizational Unit
![1_DSU6gkg_8Z3Yo9ZsJcelPA](https://github.com/user-attachments/assets/320358d0-7d2e-4588-8c94-0da54a8884f1)

#### Add User to organizational unit
![1_rq-MjvSnZYeKcfMS37FDpg](https://github.com/user-attachments/assets/0fb5c17d-b900-442c-93ae-0983ada003f2)

### Login with new user credentials
![1_p-1YiQrDPQYLeQJdYz8S_g](https://github.com/user-attachments/assets/349d0269-81be-432b-b271-d2dbc77508b2)
![1_IKcwku1dHyQkwRvVkGbwBQ](https://github.com/user-attachments/assets/4d841a99-1621-4c52-82da-8c76306067d2)

## Troubleshooting Tips
 #### If you can’t join the domain:
  - Ensure the device’s DNS is set to 192.168.50.99 and ping ADDCO1 or 192.168.50.99 to check connectivity.
   - Restart the device and try again.

#### Failed Login:
- Verify the password and ensure the time on the device matches the server (within 5 minutes).
- Check Event Viewer (under Windows Logs > Security) for errors.


## Best Practices
1. Use strong, unique passwords for the DSRM and user accounts.
2. Regularly back up the server using Windows Server Backup to protect your AD data.
3. Consider creating Organizational Units (OUs) to organize users and computers for better management.


## Conclusion
You’ve now set up a basic Active Directory environment with a single domain controller! This setup is perfect for learning, and it’s useful for a simple home lab. The more you play around with this, the more you become comfortable with advanced features like Group Policies. If you encounter issues, double-check network settings. THANK YOU!
