ﬂ
}C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Services\SessionBearerTokenHandler.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Services !
;! "
public 
sealed 
class %
SessionBearerTokenHandler -
(- . 
IHttpContextAccessor 
httpContextAccessor ,
), -
: 
DelegatingHandler 
{ 
	protected		 
override		 
Task		 
<		 
HttpResponseMessage		 /
>		/ 0
	SendAsync		1 :
(		: ;
HttpRequestMessage

 
request

 "
,

" #
CancellationToken 
cancellationToken +
)+ ,
{ 
var 
context 
= 
httpContextAccessor )
.) *
HttpContext* 5
;5 6
var 
token 
= 
context 
? 
. 
Session $
.$ %
	GetString% .
(. /
$str/ ?
)? @
;@ A
if 

( 
! 
string 
. 
IsNullOrWhiteSpace &
(& '
token' ,
), -
)- .
{ 	
request 
. 
Headers 
. 
Authorization )
=* +
new %
AuthenticationHeaderValue -
(- .
$str. 6
,6 7
token8 =
)= >
;> ?
} 	
return 
base 
. 
	SendAsync 
( 
request %
,% &
cancellationToken' 8
)8 9
;9 :
} 
} à

|C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Services\LogisticsProviderService.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Services !
;! "
public 
class $
LogisticsProviderService %
{ 
private 
const 
string 
ApiUsername $
=% &
$str' 9
;9 :
private		 
const		 
string		 
ApiPassword		 $
=		% &
$str		' ?
;		? @
private 
const 
string 
ApiKey 
=  !
$str #
;# $
public 

string 
GetConfiguration "
(" #
)# $
{ 
return 
$" 
$str 
{ 
ApiUsername $
}$ %
$str% '
"' (
+) *
$" 
$str 
{ 
ApiPassword $
}$ %
$str% '
"' (
+) *
$" 
$str 
{ 
ApiKey 
} 
"  
;  !
} 
}'' ¥
ÇC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Services\SensitiveDataProtectionService.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Services !
;! "
public 
class *
SensitiveDataProtectionService +
{ 
private 
readonly 
IDataProtector #

_protector$ .
;. /
public		 
*
SensitiveDataProtectionService		 )
(		) *#
IDataProtectionProvider

 
provider

  (
)

( )
{ 

_protector 
= 
provider 
. 
CreateProtector -
(- .
$str /
)/ 0
;0 1
} 
public 

string 
Protect 
( 
string  
value! &
)& '
{ 
return 

_protector 
. 
Protect !
(! "
value" '
)' (
;( )
} 
public 

string 
	Unprotect 
( 
string "
protectedValue# 1
)1 2
{ 
return 

_protector 
. 
	Unprotect #
(# $
protectedValue$ 2
)2 3
;3 4
} 
} ü
wC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Services\PasswordDemoService.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Services !
;! "
public 
sealed 
class 
DemoUser 
{ 
public 

string 
Username 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public 

string 
PasswordHash 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
$str/ 1
;1 2
}		 
public 
class 
PasswordDemoService  
{ 
private 
readonly 
PasswordHasher #
<# $
DemoUser$ ,
>, -
_hasher. 5
=6 7
new8 ;
(; <
)< =
;= >
private 
readonly 

Dictionary 
<  
string  &
,& '
DemoUser( 0
>0 1
_users2 8
;8 9
public 

PasswordDemoService 
( 
)  
{ 
var 
	operator1 
= 
new 
DemoUser $
{ 	
Username 
= 
$str "
} 	
;	 

	operator1 
. 
PasswordHash 
=  
_hasher! (
.( )
HashPassword) 5
(5 6
	operator1 
, 
$str 
) 
; 
_users 
= 
new 

Dictionary 
<  
string  &
,& '
DemoUser( 0
>0 1
{ 	
[ 
	operator1 
. 
Username 
]  
=! "
	operator1# ,
} 	
;	 

}   
public"" 

bool"" 
ValidatePassword""  
(""  !
string## 
username## 
,## 
string$$ 
password$$ 
)$$ 
{%% 
if&& 

(&& 
!&& 
_users&& 
.&& 
TryGetValue&& 
(&&  
username&&  (
,&&( )
out&&* -
var&&. 1
user&&2 6
)&&6 7
)&&7 8
return'' 
false'' 
;'' 
var)) 
result)) 
=)) 
_hasher)) 
.))  
VerifyHashedPassword)) 1
())1 2
user** 
,** 
user++ 
.++ 
PasswordHash++ 
,++ 
password,, 
),, 
;,, 
return.. 
result.. 
!=.. &
PasswordVerificationResult.. 3
...3 4
Failed..4 :
;..: ;
}// 
public11 

string11 
GetStoredPassword11 #
(11# $
string11$ *
username11+ 3
)113 4
{22 
return33 
_users33 
.33 
TryGetValue33 !
(33! "
username33" *
,33* +
out33, /
var330 3
user334 8
)338 9
?44 
user44 
.44 
PasswordHash44 
:55 
$str55 
;55 
}66 
}77 ‰P
bC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder 
. 
Services 
. 
	AddScoped 
< $
LogisticsProviderService 3
>3 4
(4 5
)5 6
;6 7
builder 
. 
Services 
. 
AddSingleton 
< 
PasswordDemoService 1
>1 2
(2 3
)3 4
;4 5
builder 
. 
Services 
. 
AddDataProtection 
( 
) 
. 
SetApplicationName 
( 
$str $
)$ %
. #
PersistKeysToFileSystem 
( 
new 
DirectoryInfo 
( 
$str s
)s t
)t u
;u v
builder 
. 
Services 
. 
AddSingleton 
< *
SensitiveDataProtectionService <
>< =
(= >
)> ?
;? @
builder 
. 
Services 
. #
AddControllersWithViews (
(( )
)) *
;* +
builder 
. 
Services 
. 
AddHttpClient 
( 
$str .
,. /
client0 6
=>7 9
{ 
var 
baseAddress 
= 
builder 
. 
Configuration +
[+ ,
$str, A
]A B
?? 

throw 
new %
InvalidOperationException .
(. /
$str/ P
)P Q
;Q R
client 

.
 
BaseAddress 
= 
new 
Uri  
(  !
baseAddress! ,
), -
;- .
client 

.
 
Timeout 
= 
TimeSpan 
. 
FromSeconds )
() *
$num* +
)+ ,
;, -
} 
) 
; 
builder   
.   
Services   
.   
AddTransient   
<   %
SessionBearerTokenHandler   7
>  7 8
(  8 9
)  9 :
;  : ;
builder"" 
."" 
Services"" 
.## 
AddHttpClient## 
(## 
$str## #
,### $
(##% &
serviceProvider##& 5
,##5 6
client##7 =
)##= >
=>##? A
{$$ 
var%% 
configuration%% 
=%% 
serviceProvider&& 
.&& 
GetRequiredService&& .
<&&. /
IConfiguration&&/ =
>&&= >
(&&> ?
)&&? @
;&&@ A
var(( 
baseUrl(( 
=(( 
configuration(( #
[((# $
$str(($ 1
]((1 2
??)) 
throw)) 
new)) %
InvalidOperationException)) 2
())2 3
$str** :
)**: ;
;**; <
client,, 
.,, 
BaseAddress,, 
=,, 
new,,  
Uri,,! $
(,,$ %
baseUrl,,% ,
),,, -
;,,- .
client-- 
.-- 
Timeout-- 
=-- 
TimeSpan-- !
.--! "
FromSeconds--" -
(--- .
$num--. 0
)--0 1
;--1 2
}.. 
).. 
.// !
AddHttpMessageHandler// 
<// %
SessionBearerTokenHandler// 4
>//4 5
(//5 6
)//6 7
;//7 8
builderHH 
.HH 
ServicesHH 
.II 
AddAuthenticationII 
(II (
CookieAuthenticationDefaultsJJ $
.JJ$ % 
AuthenticationSchemeJJ% 9
)JJ9 :
.KK 
	AddCookieKK 
(KK 
optionsKK 
=>KK 
{LL 
optionsMM 
.MM 
CookieMM 
.MM 
NameMM 
=MM 
$strMM /
;MM/ 0
optionsNN 
.NN 
CookieNN 
.NN 
HttpOnlyNN 
=NN  !
trueNN" &
;NN& '
optionsOO 
.OO 
CookieOO 
.OO 
SecurePolicyOO #
=OO$ %
CookieSecurePolicyOO& 8
.OO8 9
AlwaysOO9 ?
;OO? @
optionsPP 
.PP 
CookiePP 
.PP 
SameSitePP 
=PP  !
SameSiteModePP" .
.PP. /
LaxPP/ 2
;PP2 3
optionsRR 
.RR 
	LoginPathRR 
=RR 
$strRR ,
;RR, -
optionsSS 
.SS 
AccessDeniedPathSS  
=SS! "
$strSS# 7
;SS7 8
}TT 
)TT 
;TT 
builderVV 
.VV 
ServicesVV 
.VV 
AddAuthorizationVV !
(VV! "
)VV" #
;VV# $
builderXX 
.XX 
ServicesXX 
.XX %
AddDistributedMemoryCacheXX *
(XX* +
)XX+ ,
;XX, -
builderZZ 
.ZZ 
ServicesZZ 
.ZZ 

AddSessionZZ 
(ZZ 
optionsZZ #
=>ZZ$ &
{[[ 
options\\ 
.\\ 
Cookie\\ 
.\\ 
Name\\ 
=\\ 
$str\\ .
;\\. /
options]] 
.]] 
Cookie]] 
.]] 
HttpOnly]] 
=]] 
true]] "
;]]" #
options^^ 
.^^ 
Cookie^^ 
.^^ 
SecurePolicy^^ 
=^^  !
CookieSecurePolicy^^" 4
.^^4 5
Always^^5 ;
;^^; <
options__ 
.__ 
Cookie__ 
.__ 
SameSite__ 
=__ 
SameSiteMode__ *
.__* +
Lax__+ .
;__. /
optionsaa 
.aa 
IdleTimeoutaa 
=aa 
TimeSpanaa "
.aa" #
FromMinutesaa# .
(aa. /
$numaa/ 1
)aa1 2
;aa2 3
optionsbb 
.bb 
Cookiebb 
.bb 
IsEssentialbb 
=bb  
truebb! %
;bb% &
}cc 
)cc 
;cc 
builderee 
.ee 
Servicesee 
.ee "
AddHttpContextAccessoree '
(ee' (
)ee( )
;ee) *
vargg 
appgg 
=gg 	
buildergg
 
.gg 
Buildgg 
(gg 
)gg 
;gg 
ifii 
(ii 
!ii 
appii 
.ii 	
Environmentii	 
.ii 
IsDevelopmentii "
(ii" #
)ii# $
)ii$ %
{jj 
appkk 
.kk 
UseExceptionHandlerkk 
(kk 
$strkk )
)kk) *
;kk* +
appll 
.ll 
UseHstsll 
(ll 
)ll 
;ll 
}mm 
elsenn 
{nn 
appoo 
.oo %
UseDeveloperExceptionPageoo !
(oo! "
)oo" #
;oo# $
}pp 
appvv 
.vv 
UseHttpsRedirectionvv 
(vv 
)vv 
;vv 
appww 
.ww 
UseStaticFilesww 
(ww 
)ww 
;ww 
appzz 
.zz 
Usezz 
(zz 
asynczz 
(zz 
contextzz 
,zz 
nextzz 
)zz 
=>zz  
{{{ 
context|| 
.|| 
Response|| 
.|| 
Headers|| 
[|| 
$str|| 5
]||5 6
=||7 8
$str||9 B
;||B C
context~~ 
.~~ 
Response~~ 
.~~ 
Headers~~ 
[~~ 
$str~~ .
]~~. /
=~~0 1
$str )
;) *
context
ÅÅ 
.
ÅÅ 
Response
ÅÅ 
.
ÅÅ 
Headers
ÅÅ 
[
ÅÅ 
$str
ÅÅ 1
]
ÅÅ1 2
=
ÅÅ3 4
$str
ÇÇ 2
;
ÇÇ2 3
context
ÑÑ 
.
ÑÑ 
Response
ÑÑ 
.
ÑÑ 
Headers
ÑÑ 
[
ÑÑ 
$str
ÑÑ .
]
ÑÑ. /
=
ÑÑ0 1
$str
ÑÑ2 8
;
ÑÑ8 9
context
ÜÜ 
.
ÜÜ 
Response
ÜÜ 
.
ÜÜ 
Headers
ÜÜ 
[
ÜÜ 
$str
ÜÜ 6
]
ÜÜ6 7
=
ÜÜ8 9
$str
áá 
+
áá  
$str
àà 
+
àà 
$str
ââ 
+
ââ 
$str
ää  
+
ää! "
$str
ãã 
+
ãã 
$str
åå 
+
åå  
$str
çç 
+
çç 
$str
éé 
+
éé 
$str
èè 
+
èè  
$str
êê  
;
êê  !
await
íí 	
next
íí
 
(
íí 
)
íí 
;
íí 
}ìì 
)
ìì 
;
ìì 
appïï 
.
ïï 

UseRouting
ïï 
(
ïï 
)
ïï 
;
ïï 
appóó 
.
óó 

UseSession
óó 
(
óó 
)
óó 
;
óó 
appôô 
.
ôô 
UseAuthentication
ôô 
(
ôô 
)
ôô 
;
ôô 
appõõ 
.
õõ 
UseAuthorization
õõ 
(
õõ 
)
õõ 
;
õõ 
appùù 
.
ùù  
MapControllerRoute
ùù 
(
ùù 
name
ûû 
:
ûû 	
$str
ûû
 
,
ûû 
pattern
üü 
:
üü 
$str
üü 5
)
üü5 6
;
üü6 7
app°° 
.
°° 
Run
°° 
(
°° 
)
°° 	
;
°°	 
Ç
yC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\TransportDocumentImport.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
class #
TransportDocumentImport $
{ 
public 

string 
DocumentNumber  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
$str1 3
;3 4
public 

string 
Plate 
{ 
get 
; 
set "
;" #
}$ %
=& '
$str( *
;* +
public 

string 

DriverName 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
$str- /
;/ 0
public 

string 
Product 
{ 
get 
;  
set! $
;$ %
}& '
=( )
$str* ,
;, -
public		 

decimal		 
Quantity		 
{		 
get		 !
;		! "
set		# &
;		& '
}		( )
}

 
public 
class !
InternalDepotSettings "
{ 
public 

string 
InternalCode 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
$str/ 1
;1 2
public 

bool 
MaintenanceMode 
{  !
get" %
;% &
set' *
;* +
}, -
} Ø
wC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\PasswordDemoViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class !
PasswordDemoViewModel )
{ 
public 

string 
Username 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ 6
;6 7
public 

string 
Password 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public		 

string		 
?		 
Result		 
{		 
get		 
;		  
set		! $
;		$ %
}		& '
}

 π
oC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\HomeViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class 
HomeViewModel !
{ 
public 

bool 
? 
ApiAvailable 
{ 
get  #
;# $
set% (
;( )
}* +
public 

string 
? 

ApiMessage 
{ 
get  #
;# $
set% (
;( )
}* +
public 

string 
? 
PlateSearch 
{  
get! $
;$ %
set& )
;) *
}+ ,
public

 

string

 
?

 
SearchError

 
{

  
get

! $
;

$ %
set

& )
;

) *
}

+ ,
public 

List 
<  
VehicleTripViewModel $
>$ %
Trips& +
{, -
get. 1
;1 2
set3 6
;6 7
}8 9
=: ;
[< =
]= >
;> ?
} 
public 
sealed 
record  
VehicleTripViewModel )
() *
int 
Id 

,
 
string 

Plate 
, 
string 


DriverName 
, 
string 

DocumentNumber 
, 
string 

Product 
) 
; ˚
{C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\ExternalDocumentViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
class %
ExternalDocumentViewModel &
{ 
public 

string 
Url 
{ 
get 
; 
set  
;  !
}" #
=$ %
$str& (
;( )
public 

string 
? 
Content 
{ 
get  
;  !
set" %
;% &
}' (
public

 

string

 
?

 
Error

 
{

 
get

 
;

 
set

  #
;

# $
}

% &
} Ó
pC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\ErrorViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class 
ErrorViewModel "
{ 
public 

string 
? 
	RequestId 
{ 
get "
;" #
set$ '
;' (
}) *
public 

bool 
ShowRequestId 
=>  
!! "
string" (
.( )
IsNullOrEmpty) 6
(6 7
	RequestId7 @
)@ A
;A B
} ¶
xC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\DriverArrivalViewModel.cs
public 
sealed 
record "
DriverArrivalViewModel +
(+ ,
string 

Plate 
, 
string 


DriverName 
, 
string 

DocumentNumber 
) 
; Ä
{C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\DeviceDiagnosticViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
class %
DeviceDiagnosticViewModel &
{ 
public 

string 
	IpAddress 
{ 
get !
;! "
set# &
;& '
}( )
=* +
$str, .
;. /
public 

string 
? 
Result 
{ 
get 
;  
set! $
;$ %
}& '
public

 

string

 
?

 
Error

 
{

 
get

 
;

 
set

  #
;

# $
}

% &
} ç
zC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\DeserializationViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class $
DeserializationViewModel ,
{ 
public 

string 
Json 
{ 
get 
; 
set !
;! "
}# $
=% &
$str' 
; 
public 

string 
? 
Result 
{ 
get 
;  
set! $
;$ %
}& '
public 

string 
? 
Error 
{ 
get 
; 
set  #
;# $
}% &
} Ó
{C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\AuthorizationLabViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class #
AuthorizationTestResult +
{ 
public 

string 
TestName 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public 

string 
Endpoint 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public		 

int		 

StatusCode		 
{		 
get		 
;		  
set		! $
;		$ %
}		& '
public 

string 
StatusDescription #
{$ %
get& )
;) *
set+ .
;. /
}0 1
=2 3
$str4 6
;6 7
public 

string 
Response 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
} 
public 
sealed 
class %
AuthorizationLabViewModel -
{ 
public 

string 
Username 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public 

string 
Role 
{ 
get 
; 
set !
;! "
}# $
=% &
$str' )
;) *
public 

List 
< #
AuthorizationTestResult '
>' (
Results) 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
=? @
[A B
]B C
;C D
} Ø
rC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\ArrivalViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
class 
ArrivalViewModel 
{ 
public 

string 
Plate 
{ 
get 
; 
set "
;" #
}$ %
=& '
$str( *
;* +
public 

string 

DriverName 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
$str- /
;/ 0
public

 

string

 
Message

 
{

 
get

 
;

  
set

! $
;

$ %
}

& '
=

( )
$str

* ,
;

, -
public 

string 
? 
SearchMessage  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

string 
? 
Error 
{ 
get 
; 
set  #
;# $
}% &
public 

List 
<  
ArrivalItemViewModel $
>$ %
Arrivals& .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
== >
[? @
]@ A
;A B
} 
public 
sealed 
record  
ArrivalItemViewModel )
() *
int 
Id 

,
 
string 

Plate 
, 
string 


DriverName 
, 
string 

Message 
, 
string 

ArrivalDate 
) 
; õ	
sC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\ApiLoginViewModel.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class 
ApiLoginViewModel %
{ 
[ 
Required 
] 
public 

string 
Username 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
[

 
Required

 
]

 
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
public 

string 
Password 
{ 
get  
;  !
set" %
;% &
}' (
=) *
$str+ -
;- .
public 

string 
? 
Error 
{ 
get 
; 
set  #
;# $
}% &
} √
yC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Models\AccessControlViewModels.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Models 
;  
public 
sealed 
class 
AccessDocument "
{ 
public 

int 
Id 
{ 
get 
; 
set 
; 
} 
public 

string 
DocumentNumber  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
$str1 3
;3 4
public

 

string

 
Plate

 
{

 
get

 
;

 
set

 "
;

" #
}

$ %
=

& '
$str

( *
;

* +
public 

string 

DriverName 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
$str- /
;/ 0
public 

string 
Owner 
{ 
get 
; 
set "
;" #
}$ %
=& '
$str( *
;* +
public 

string 
Product 
{ 
get 
;  
set! $
;$ %
}& '
=( )
$str* ,
;, -
public 

string 
Status 
{ 
get 
; 
set  #
;# $
}% &
=' (
$str) 2
;2 3
} É'
~C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\SensitiveDataController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public 
class #
SensitiveDataController $
($ %$
LogisticsProviderService		 $
logisticsProviderService		 5
,		5 6
IConfiguration

 
configuration

  
)

  !
: 

Controller 
{ 
[ 
HttpGet 
] 
public 

IActionResult 
Index 
( 
)  
{ 
return 
View 
( 
) 
; 
} 
[ 
HttpGet 
] 
public 

IActionResult 
ExposeCredentials *
(* +
)+ ,
{ 
return 
Content 
( $
logisticsProviderService $
.$ %
GetConfiguration% 5
(5 6
)6 7
,7 8
$str 
) 
; 
} 
[ 
HttpGet 
] 
public 

IActionResult "
ExposeConnectionString /
(/ 0
)0 1
{ 
var"" 
connectionString"" 
="" 
configuration## 
.## 
GetConnectionString## -
(##- .
$str##. :
)##: ;
;##; <
return%% 
Content%% 
(%% 
connectionString&& 
??&& 
$str&&  0
,&&0 1
$str'' 
)'' 
;'' 
}(( 
[AA 
HttpGetAA 
]AA 
publicBB 

IActionResultBB 
ExposeDriverDataBB )
(BB) *
)BB* +
{CC 
varDD 
driverDD 
=DD 
newDD 
DriverRecordDD %
{EE 	
PlateFF 
=FF 
$strFF 
,FF 

DriverNameGG 
=GG 
$strGG &
,GG& '
PhoneNumberHH 
=HH 
$strHH +
,HH+ ,
EmailII 
=II 
$strII .
,II. /
HomeAddressJJ 
=JJ 
$strJJ /
,JJ/ 0
TaxCodeKK 
=KK 
$strKK (
,KK( ) 
DrivingLicenceNumberLL  
=LL! "
$strLL# .
,LL. /
DocumentNumberMM 
=MM 
$strMM +
}NN 	
;NN	 

varPP 
resultPP 
=PP 
newPP "
DriverArrivalViewModelPP /
(PP/ 0
driverQQ 
.QQ 
PlateQQ 
,QQ 
driverRR 
.RR 

DriverNameRR 
,RR 
driverSS 
.SS 
DocumentNumberSS !
)SS! "
;SS" #
returnUU 
JsonUU 
(UU 
resultUU 
)UU 
;UU 
}VV 
}WW 
publicYY 
sealedYY 
classYY 
DriverRecordYY  
{ZZ 
public[[ 

string[[ 
Plate[[ 
{[[ 
get[[ 
;[[ 
set[[ "
;[[" #
}[[$ %
=[[& '
$str[[( *
;[[* +
public\\ 

string\\ 

DriverName\\ 
{\\ 
get\\ "
;\\" #
set\\$ '
;\\' (
}\\) *
=\\+ ,
$str\\- /
;\\/ 0
public]] 

string]] 
PhoneNumber]] 
{]] 
get]]  #
;]]# $
set]]% (
;]]( )
}]]* +
=]], -
$str]]. 0
;]]0 1
public^^ 

string^^ 
Email^^ 
{^^ 
get^^ 
;^^ 
set^^ "
;^^" #
}^^$ %
=^^& '
$str^^( *
;^^* +
public__ 

string__ 
HomeAddress__ 
{__ 
get__  #
;__# $
set__% (
;__( )
}__* +
=__, -
$str__. 0
;__0 1
public`` 

string`` 
TaxCode`` 
{`` 
get`` 
;``  
set``! $
;``$ %
}``& '
=``( )
$str``* ,
;``, -
publicaa 

stringaa  
DrivingLicenceNumberaa &
{aa' (
getaa) ,
;aa, -
setaa. 1
;aa1 2
}aa3 4
=aa5 6
$straa7 9
;aa9 :
publicbb 

stringbb 
DocumentNumberbb  
{bb! "
getbb# &
;bb& '
setbb( +
;bb+ ,
}bb- .
=bb/ 0
$strbb1 3
;bb3 4
}cc ö
âC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\SecurityMisconfigurationController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public 
class .
"SecurityMisconfigurationController /
:0 1

Controller2 <
{ 
[		 
HttpGet		 
]		 
public

 

IActionResult

 
Index

 
(

 
)

  
{ 
return 
View 
( 
) 
; 
} 
[ 
HttpGet 
] 
public 

IActionResult 
TriggerError %
(% &
)& '
{ 
throw 
new %
InvalidOperationException +
(+ ,
$str *
++ ,
$str .
+/ 0
$str ,
), -
;- .
} 
[11 
HttpGet11 
]11 
public22 

IActionResult22 
Configuration22 &
(22& '
)22' (
{33 
return44 
Json44 
(44 
new44 
{55 	
Application66 
=66 
$str66 &
,66& '
Status77 
=77 
$str77 "
}88 	
)88	 

;88
 
}99 
};; Ç
}C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\InternalTestController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
public 
class "
InternalTestController #
:$ %

Controller& 0
{ 
[ 
HttpGet 
( 
$str %
)% &
]& '
public		 

IActionResult		 
DepotStatus		 $
(		$ %
)		% &
{

 
if 

( 
HttpContext 
. 

Connection "
." #
RemoteIpAddress# 2
is3 5
not6 9
{: ;
}< =
address> E
||F H
! 
System 
. 
Net 
. 
	IPAddress !
.! "

IsLoopback" ,
(, -
address- 4
)4 5
)5 6
{ 	
return 
Forbid 
( 
) 
; 
} 	
return 
Json 
( 
new 
{ 	
Service 
= 
$str 6
,6 7
Environment 
= 
$str '
,' (
	TankLevel 
= 
$str 
, 
ValveController 
= 
$str &
,& '
Message 
= 
$str @
} 	
)	 

;
 
} 
} ‹4
uC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\HomeController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
public 
class 
HomeController 
( 
IHttpClientFactory .
httpClientFactory/ @
,@ A
ILoggerB I
<I J
HomeControllerJ X
>X Y
loggerZ `
)` a
:b c

Controllerd n
{ 
public		 

IActionResult		 
Index		 
(		 
)		  
{

 
return 
View 
( 
new 
HomeViewModel %
(% &
)& '
)' (
;( )
} 
[ 
HttpPost 
] 
public 

async 
Task 
< 
IActionResult #
># $
CheckApi% -
(- .
CancellationToken. ?
cancellationToken@ Q
)Q R
{ 
var 
model 
= 
new 
HomeViewModel %
(% &
)& '
;' (
try 
{ 	
var 
client 
= 
httpClientFactory *
.* +
CreateClient+ 7
(7 8
$str8 G
)G H
;H I
using 
var 
response 
=  
await! &
client' -
.- .
GetAsync. 6
(6 7
$str7 C
,C D
cancellationTokenE V
)V W
;W X
response 
. #
EnsureSuccessStatusCode ,
(, -
)- .
;. /
var 
status 
= 
await 
response '
.' (
Content( /
./ 0
ReadFromJsonAsync0 A
<A B
ApiStatusResponseB S
>S T
(T U
cancellationTokenU f
)f g
;g h
model 
. 

ApiMessage 
= 
status %
?% &
.& '
Message' .
??/ 1
$str2 _
;_ `
model 
. 
ApiAvailable 
=  
true! %
;% &
} 	
catch 
( 
	Exception 
ex 
) 
when !
(" #
ex# %
is& ( 
HttpRequestException) =
or> @!
TaskCanceledExceptionA V
)V W
{ 	
logger   
.   

LogWarning   
(   
ex    
,    !
$str  " G
)  G H
;  H I
model!! 
.!! 

ApiMessage!! 
=!! 
$str!! h
;!!h i
model"" 
."" 
ApiAvailable"" 
=""  
false""! &
;""& '
}## 	
return%% 
View%% 
(%% 
$str%% 
,%% 
model%% "
)%%" #
;%%# $
}&& 
[(( 
ResponseCache(( 
((( 
Duration(( 
=(( 
$num(( 
,((  
Location((! )
=((* +!
ResponseCacheLocation((, A
.((A B
None((B F
,((F G
NoStore((H O
=((P Q
true((R V
)((V W
]((W X
public)) 

IActionResult)) 
Error)) 
()) 
)))  
=>))! #
View))$ (
())( )
new))) ,
ErrorViewModel))- ;
{** 
	RequestId++ 
=++ 
Activity++ 
.++ 
Current++ $
?++$ %
.++% &
Id++& (
??++) +
HttpContext++, 7
.++7 8
TraceIdentifier++8 G
},, 
),, 
;,, 
[.. 
HttpPost.. 
].. 
public00 

async00 
Task00 
<00 
IActionResult00 #
>00# $
SearchTrips00% 0
(000 1
HomeViewModel11 
model11 
,11 
CancellationToken22 
cancellationToken22 '
)22' (
{33 
model44 
.44 
PlateSearch44 
=44 
model44 !
.44! "
PlateSearch44" -
?44- .
.44. /
Trim44/ 3
(443 4
)444 5
;445 6
if66 

(66 
string66 
.66 
IsNullOrWhiteSpace66 %
(66% &
model66& +
.66+ ,
PlateSearch66, 7
)667 8
)668 9
{77 	
model88 
.88 
SearchError88 
=88 
$str88  8
;888 9
return99 
View99 
(99 
$str99 
,99  
model99! &
)99& '
;99' (
}:: 	
try<< 
{== 	
var>> 
client>> 
=>> 
httpClientFactory>> *
.>>* +
CreateClient>>+ 7
(>>7 8
$str>>8 G
)>>G H
;>>H I
var@@ 
plate@@ 
=@@ 
Uri@@ 
.@@ 
EscapeDataString@@ ,
(@@, -
model@@- 2
.@@2 3
PlateSearch@@3 >
)@@> ?
;@@? @
modelBB 
.BB 
TripsBB 
=BB 
awaitCC 
clientCC 
.CC 
GetFromJsonAsyncCC -
<CC- .
ListCC. 2
<CC2 3 
VehicleTripViewModelCC3 G
>CCG H
>CCH I
(CCI J
$"DD 
$strDD -
{DD- .
plateDD. 3
}DD3 4
"DD4 5
,DD5 6
cancellationTokenEE %
)EE% &
??EE' )
[EE* +
]EE+ ,
;EE, -
}FF 	
catchGG 
(GG  
HttpRequestExceptionGG #
)GG# $
{HH 	
modelII 
.II 
SearchErrorII 
=II 
$strII  G
;IIG H
}JJ 	
returnLL 
ViewLL 
(LL 
$strLL 
,LL 
modelLL "
)LL" #
;LL# $
}MM 
}NN 
publicPP 
sealedPP 
recordPP 
ApiStatusResponsePP &
(PP& '
stringPP' -
StatusPP. 4
,PP4 5
stringPP6 <
MessagePP= D
)PPD E
;PPE F∫>
ÇC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\ExternalDocumentsController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public		 
class		 '
ExternalDocumentsController		 (
(		( )
IHttpClientFactory

 
httpClientFactory

 (
,

( )
ILogger 
< '
ExternalDocumentsController '
>' (
logger) /
)/ 0
:1 2

Controller3 =
{ 
[ 
HttpGet 
] 
public 

IActionResult 
Index 
( 
)  
{ 
return 
View 
( 
new %
ExternalDocumentViewModel 1
(1 2
)2 3
)3 4
;4 5
} 
[CC 
HttpPostCC 
]CC 
[DD $
ValidateAntiForgeryTokenDD 
]DD 
publicEE 

asyncEE 
TaskEE 
<EE 
IActionResultEE #
>EE# $
FetchEE% *
(EE* +%
ExternalDocumentViewModelFF !
modelFF" '
,FF' (
CancellationTokenGG 
cancellationTokenGG +
)GG+ ,
{HH 
ifNN 

(NN 
!NN 
UriNN 
.NN 
	TryCreateNN 
(NN 
modelOO 
.OO 
UrlOO 
,OO 
UriKindPP 
.PP 
AbsolutePP  
,PP  !
outQQ 
varQQ 
uriQQ 
)QQ 
)QQ 
{RR 	
modelSS 
.SS 
ErrorSS 
=SS 
$strSS (
;SS( )
returnTT 
ViewTT 
(TT 
$strTT 
,TT  
modelTT! &
)TT& '
;TT' (
}UU 	
ifXX 

(XX 
uriXX 
.XX 
SchemeXX 
!=XX 
UriXX 
.XX 
UriSchemeHttpsXX ,
)XX, -
{YY 	
modelZZ 
.ZZ 
ErrorZZ 
=ZZ 
$strZZ 8
;ZZ8 9
return[[ 
View[[ 
([[ 
$str[[ 
,[[  
model[[! &
)[[& '
;[[' (
}\\ 	
var__ 
allowedHost__ 
=__ 
$str__ @
;__@ A
ifaa 

(aa 
!aa 
stringaa 
.aa 
Equalsaa 
(aa 
uribb 
.bb 
Hostbb 
,bb 
allowedHostcc 
,cc 
StringComparisondd  
.dd  !
OrdinalIgnoreCasedd! 2
)dd2 3
)dd3 4
{ee 	
modelff 
.ff 
Errorff 
=ff 
$strff ?
;ff? @
returngg 
Viewgg 
(gg 
$strgg 
,gg  
modelgg! &
)gg& '
;gg' (
}hh 	
ifkk 

(kk 
urikk 
.kk 
Portkk 
!=kk 
$numkk 
||kk 
!ll 
stringll 
.ll 
IsNullOrEmptyll !
(ll! "
urill" %
.ll% &
UserInfoll& .
)ll. /
)ll/ 0
{mm 	
modelnn 
.nn 
Errornn 
=nn 
$strnn 0
;nn0 1
returnoo 
Viewoo 
(oo 
$stroo 
,oo  
modeloo! &
)oo& '
;oo' (
}pp 	
tryrr 
{ss 	
usinguu 
varuu 
handleruu 
=uu 
newuu  #
SocketsHttpHandleruu$ 6
{vv 
AllowAutoRedirectww !
=ww" #
falseww$ )
}xx 
;xx 
usingzz 
varzz 
clientzz 
=zz 
newzz "

HttpClientzz# -
(zz- .
handlerzz. 5
)zz5 6
{{{ 
Timeout|| 
=|| 
TimeSpan|| "
.||" #
FromSeconds||# .
(||. /
$num||/ 0
)||0 1
}}} 
;}} 
using 
var 
response 
=  
await! &
client' -
.- .
GetAsync. 6
(6 7
uri
ÄÄ 
,
ÄÄ "
HttpCompletionOption
ÅÅ $
.
ÅÅ$ %!
ResponseHeadersRead
ÅÅ% 8
,
ÅÅ8 9
cancellationToken
ÇÇ !
)
ÇÇ! "
;
ÇÇ" #
if
ÖÖ 
(
ÖÖ 
(
ÖÖ 
int
ÖÖ 
)
ÖÖ 
response
ÖÖ 
.
ÖÖ 

StatusCode
ÖÖ (
is
ÖÖ) +
>=
ÖÖ, .
$num
ÖÖ/ 2
and
ÖÖ3 6
<
ÖÖ7 8
$num
ÖÖ9 <
)
ÖÖ< =
{
ÜÜ 
model
áá 
.
áá 
Error
áá 
=
áá 
$str
áá :
;
áá: ;
return
àà 
View
àà 
(
àà 
$str
àà #
,
àà# $
model
àà% *
)
àà* +
;
àà+ ,
}
ââ 
response
ãã 
.
ãã %
EnsureSuccessStatusCode
ãã ,
(
ãã, -
)
ãã- .
;
ãã. /
const
éé 
int
éé 
maxSize
éé 
=
éé 
$num
éé  $
*
éé% &
$num
éé' +
;
éé+ ,
if
êê 
(
êê 
response
êê 
.
êê 
Content
êê  
.
êê  !
Headers
êê! (
.
êê( )
ContentLength
êê) 6
>
êê7 8
maxSize
êê9 @
)
êê@ A
{
ëë 
model
íí 
.
íí 
Error
íí 
=
íí 
$str
íí B
;
ííB C
return
ìì 
View
ìì 
(
ìì 
$str
ìì #
,
ìì# $
model
ìì% *
)
ìì* +
;
ìì+ ,
}
îî 
var
ññ 
bytes
ññ 
=
ññ 
await
ññ 
response
ññ &
.
ññ& '
Content
ññ' .
.
ññ. /"
ReadAsByteArrayAsync
ññ/ C
(
ññC D
cancellationToken
óó !
)
óó! "
;
óó" #
if
ôô 
(
ôô 
bytes
ôô 
.
ôô 
Length
ôô 
>
ôô 
maxSize
ôô &
)
ôô& '
{
öö 
model
õõ 
.
õõ 
Error
õõ 
=
õõ 
$str
õõ B
;
õõB C
return
úú 
View
úú 
(
úú 
$str
úú #
,
úú# $
model
úú% *
)
úú* +
;
úú+ ,
}
ùù 
model
üü 
.
üü 
Content
üü 
=
üü 
System
üü "
.
üü" #
Text
üü# '
.
üü' (
Encoding
üü( 0
.
üü0 1
UTF8
üü1 5
.
üü5 6
	GetString
üü6 ?
(
üü? @
bytes
üü@ E
)
üüE F
;
üüF G
}
†† 	
catch
°° 
(
°° 
	Exception
°° 
ex
°° 
)
°° 
when
°° !
(
°°" #
ex
¢¢ 
is
¢¢ "
HttpRequestException
¢¢ &
or
¢¢' )#
TaskCanceledException
££ !
)
££! "
{
§§ 	
logger
•• 
.
•• 

LogWarning
•• 
(
•• 
ex
••  
,
••  !
$str
••" >
)
••> ?
;
••? @
model
¶¶ 
.
¶¶ 
Error
¶¶ 
=
¶¶ 
$str
¶¶ <
;
¶¶< =
}
ßß 	
return
©© 
View
©© 
(
©© 
$str
©© 
,
©© 
model
©© "
)
©©" #
;
©©# $
}
™™ 
}¨¨ Î
zC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\DocumentsController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public 
class 
DocumentsController  
:! "

Controller# -
{		 
private

 
readonly

 
string

 
_documentsPath

 *
;

* +
public 

DocumentsController 
( 
IWebHostEnvironment 2
environment3 >
)> ?
{ 
_documentsPath 
= 
Path 
. 
Combine %
(% &
environment 
. 
ContentRootPath '
,' (
$str 
) 
; 
} 
public 

IActionResult 
Index 
( 
)  
{ 
var 
	documents 
= 
	Directory !
. 
GetFiles 
( 
_documentsPath $
,$ %
$str& -
)- .
. 
Select 
( 
Path 
. 
GetFileName $
)$ %
. 
ToList 
( 
) 
; 
return 
View 
( 
	documents 
) 
; 
} 
public"" 

IActionResult"" 
Download"" !
(""! "
string""" (
fileName"") 1
)""1 2
{## 
var;; 
fileNameOnly;; 
=;; 
Path;; 
.;;  
GetFileName;;  +
(;;+ ,
fileName;;, 4
);;4 5
;;;5 6
var== 
filePath== 
=== 
Path== 
.== 
GetFullPath== '
(==' (
Path>> 
.>> 
Combine>> 
(>> 
_documentsPath>> '
,>>' (
fileNameOnly>>) 5
)>>5 6
)>>6 7
;>>7 8
var@@ 
documentsRoot@@ 
=@@ 
Path@@  
.@@  !
GetFullPath@@! ,
(@@, -
_documentsPath@@- ;
)@@; <
+AA 
PathAA 
.AA "
DirectorySeparatorCharAA )
;AA) *
ifCC 

(CC 
!CC 
filePathCC 
.CC 

StartsWithCC  
(CC  !
documentsRootDD 
,DD 
StringComparisonEE  
.EE  !
OrdinalIgnoreCaseEE! 2
)EE2 3
)EE3 4
{FF 	
returnGG 

BadRequestGG 
(GG 
$strGG 6
)GG6 7
;GG7 8
}HH 	
ifJJ 

(JJ 
!JJ 
SystemJJ 
.JJ 
IOJJ 
.JJ 
FileJJ 
.JJ 
ExistsJJ "
(JJ" #
filePathJJ# +
)JJ+ ,
)JJ, -
returnKK 
NotFoundKK 
(KK 
)KK 
;KK 
varMM 
contentMM 
=MM 
SystemMM 
.MM 
IOMM 
.MM  
FileMM  $
.MM$ %
ReadAllBytesMM% 1
(MM1 2
filePathMM2 :
)MM: ;
;MM; <
returnOO 
FileOO 
(OO 
contentOO 
,OO 
$strOO )
,OO) *
fileNameOnlyOO+ 7
)OO7 8
;OO8 9
}PP 
}QQ ¨
ÇC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\DeviceDiagnosticsController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[

 
	Authorize

 

]


 
public 
class '
DeviceDiagnosticsController (
:) *

Controller+ 5
{ 
public 

IActionResult 
Index 
( 
)  
{ 
return 
View 
( 
new %
DeviceDiagnosticViewModel 1
(1 2
)2 3
)3 4
;4 5
} 
[ 
HttpPost 
] 
[ $
ValidateAntiForgeryToken 
] 
public 

IActionResult 
Check 
( %
DeviceDiagnosticViewModel 8
model9 >
)> ?
{ 
ifKK 

(KK 
!KK 
	IPAddressKK 
.KK 
TryParseKK 
(KK  
modelLL 
.LL 
	IpAddressLL 
,LL  
outLL! $
varLL% (
addressLL) 0
)LL0 1
)LL1 2
{MM 	
modelNN 
.NN 
ErrorNN 
=NN 
$strNN /
;NN/ 0
returnOO 
ViewOO 
(OO 
$strOO 
,OO  
modelOO! &
)OO& '
;OO' (
}PP 	
varRR 

executableRR 
=RR 
OperatingSystemRR (
.RR( )
	IsWindowsRR) 2
(RR2 3
)RR3 4
?SS 
$strSS 
:TT 
$strTT 
;TT 
varVV 
secureStartInfoVV 
=VV 
newVV !
ProcessStartInfoVV" 2
{WW 	
FileNameXX 
=XX 

executableXX !
,XX! "
UseShellExecuteYY 
=YY 
falseYY #
,YY# $"
RedirectStandardOutputZZ "
=ZZ# $
trueZZ% )
,ZZ) *!
RedirectStandardError[[ !
=[[" #
true[[$ (
,[[( )
CreateNoWindow\\ 
=\\ 
true\\ !
}]] 	
;]]	 

secureStartInfo__ 
.__ 
ArgumentList__ $
.__$ %
Add__% (
(__( )
OperatingSystem`` 
.`` 
	IsWindows`` %
(``% &
)``& '
?``( )
$str``* .
:``/ 0
$str``1 5
)``5 6
;``6 7
secureStartInfobb 
.bb 
ArgumentListbb $
.bb$ %
Addbb% (
(bb( )
$strbb) ,
)bb, -
;bb- .
secureStartInfodd 
.dd 
ArgumentListdd $
.dd$ %
Adddd% (
(dd( )
addressdd) 0
.dd0 1
ToStringdd1 9
(dd9 :
)dd: ;
)dd; <
;dd< =
usingff 
varff 
secureProcessff 
=ff  !
newff" %
Processff& -
{gg 	
	StartInfohh 
=hh 
secureStartInfohh '
}ii 	
;ii	 

secureProcesskk 
.kk 
Startkk 
(kk 
)kk 
;kk 
modelmm 
.mm 
Resultmm 
=mm 
secureProcessnn 
.nn 
StandardOutputnn (
.nn( )
	ReadToEndnn) 2
(nn2 3
)nn3 4
;nn4 5
secureProcesspp 
.pp 
WaitForExitpp !
(pp! "
)pp" #
;pp# $
returnrr 
Viewrr 
(rr 
$strrr 
,rr 
modelrr "
)rr" #
;rr# $
}ss 
}uu ¯
ÄC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\DeserializationController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public		 
class		 %
DeserializationController		 &
:		' (

Controller		) 3
{

 
[ 
HttpGet 
] 
public 

IActionResult 
Index 
( 
)  
{ 
return 
View 
( 
new $
DeserializationViewModel 0
(0 1
)1 2
)2 3
;3 4
} 
[ 
HttpPost 
] 
[ $
ValidateAntiForgeryToken 
] 
public 

IActionResult 
Import 
(  $
DeserializationViewModel  8
model9 >
)> ?
{ 
try 
{ 	
var** 
options** 
=** 
new** 
System** $
.**$ %
Text**% )
.**) *
Json*** .
.**. /!
JsonSerializerOptions**/ D
{++ "
UnmappedMemberHandling,, &
=,,' (
System-- 
.-- 
Text-- 
.-- 
Json-- 
.-- 
Serialization-- &
.--& '&
JsonUnmappedMemberHandling--' A
.--A B
Disallow--B J
}.. 
;.. 
var00 
importedDocument00  
=00! "
System11 
.11 
Text11 
.11 
Json11  
.11  !
JsonSerializer11! /
.11/ 0
Deserialize110 ;
<11; <#
TransportDocumentImport22 +
>22+ ,
(22, -
model22- 2
.222 3
Json223 7
,227 8
options229 @
)22@ A
;22A B
if44 
(44 
importedDocument44  
==44! #
null44$ (
)44( )
throw55 
new55 
System55  
.55  !
Text55! %
.55% &
Json55& *
.55* +
JsonException55+ 8
(558 9
$str559 L
)55L M
;55M N
if77 
(77 
string77 
.77 
IsNullOrWhiteSpace77 )
(77) *
importedDocument77* :
.77: ;
DocumentNumber77; I
)77I J
||77K M
string88 
.88 
IsNullOrWhiteSpace88 )
(88) *
importedDocument88* :
.88: ;
Plate88; @
)88@ A
||88B D
importedDocument99  
.99  !
Quantity99! )
<=99* ,
$num99- .
)99. /
{:: 
throw;; 
new;; 
System;;  
.;;  !
Text;;! %
.;;% &
Json;;& *
.;;* +
JsonException;;+ 8
(;;8 9
$str<< 1
)<<1 2
;<<2 3
}== 
model?? 
.?? 
Result?? 
=?? 
$"@@ 
$str@@ %
{@@% &
importedDocument@@& 6
.@@6 7
DocumentNumber@@7 E
}@@E F
"@@F G
;@@G H
}AA 	
catchBB 
(BB 
	ExceptionBB 
exBB 
)BB 
{CC 	
modelDD 
.DD 
ErrorDD 
=DD 
exDD 
.DD 
MessageDD $
;DD$ %
}EE 	
returnGG 
ViewGG 
(GG 
$strGG 
,GG 
modelGG "
)GG" #
;GG# $
}HH 
}II û
yC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\CsrfDemoController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
public

 
class

 
CsrfDemoController

 
:

  !

Controller

" ,
{ 
private 
static 
string 
_valveStatus &
=' (
$str) 1
;1 2
public 

IActionResult 
Index 
( 
)  
{ 
ViewBag 
. 
ValveStatus 
= 
_valveStatus *
;* +
ViewBag 
. 
User 
= 
User 
. 
Identity $
?$ %
.% &
Name& *
;* +
return 
View 
( 
) 
; 
} 
[ 
AllowAnonymous 
] 
[ 
HttpPost 
] 
[ $
ValidateAntiForgeryToken 
] 
public 

async 
Task 
< 
IActionResult #
># $
Login% *
(* +
)+ ,
{ 
var 
claims 
= 
new 
List 
< 
Claim #
># $
{ 	
new 
Claim 
( 

ClaimTypes  
.  !
Name! %
,% &
$str' 6
)6 7
,7 8
new   
Claim   
(   

ClaimTypes    
.    !
Role  ! %
,  % &
$str  ' 1
)  1 2
}"" 	
;""	 

var$$ 
identity$$ 
=$$ 
new$$ 
ClaimsIdentity$$ )
($$) *
claims%% 
,%% (
CookieAuthenticationDefaults&& (
.&&( ) 
AuthenticationScheme&&) =
)&&= >
;&&> ?
var(( 
	principal(( 
=(( 
new(( 
ClaimsPrincipal(( +
(((+ ,
identity((, 4
)((4 5
;((5 6
await** 
HttpContext** 
.** 
SignInAsync** %
(**% &(
CookieAuthenticationDefaults++ (
.++( ) 
AuthenticationScheme++) =
,++= >
	principal,, 
),, 
;,, 
return.. 
RedirectToAction.. 
(..  
nameof..  &
(..& '
Index..' ,
).., -
)..- .
;... /
}// 
[55 
	Authorize55 
]55 
[66 
HttpPost66 
]66 
[77 $
ValidateAntiForgeryToken77 
]77 
public88 

IActionResult88 
	OpenValve88 "
(88" #
string88# )
valveId88* 1
)881 2
{99 
_valveStatus:: 
=:: 
$str:: 
;:: 
return;; 
RedirectToAction;; 
(;;  
nameof;;  &
(;;& '
Index;;' ,
);;, -
);;- .
;;;. /
}<< 
}GG ≈
}C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\CryptographyController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public		 
class		 "
CryptographyController		 #
(		# $
PasswordDemoService

 
passwordService

 '
,

' (*
SensitiveDataProtectionService "!
dataProtectionService# 8
)8 9
: 

Controller 
{ 
private 
readonly *
SensitiveDataProtectionService 3
_dataProtection4 C
=D E!
dataProtectionServiceF [
;[ \
[ 
HttpGet 
] 
public 

IActionResult 
Index 
( 
)  
{ 
return 
View 
( 
new !
PasswordDemoViewModel -
(- .
). /
)/ 0
;0 1
} 
[ 
HttpPost 
] 
[ $
ValidateAntiForgeryToken 
] 
public 

IActionResult 
CheckPassword &
(& '!
PasswordDemoViewModel' <
model= B
)B C
{ 
var 
valid 
= 
passwordService #
.# $
ValidatePassword$ 4
(4 5
model 
. 
Username 
, 
model 
. 
Password 
) 
; 
model 
. 
Result 
= 
valid 
? 
$str *
:   
$str   $
;  $ %
return"" 
View"" 
("" 
$str"" 
,"" 
model"" "
)""" #
;""# $
}## 
[%% 
HttpGet%% 
]%% 
public&& 

IActionResult&&  
ExposeStoredPassword&& -
(&&- .
)&&. /
{'' 
return(( 
Content(( 
((( 
passwordService)) 
.)) 
GetStoredPassword)) -
())- .
$str)). 9
)))9 :
,)): ;
$str** 
)** 
;** 
}++ 
[-- 
HttpGet-- 
]-- 
public.. 

IActionResult.. 
EncryptionDemo.. '
(..' (
)..( )
{// 
const00 
string00 
taxCode00 
=00 
$str00 1
;001 2
var22 
	encrypted22 
=22 
_dataProtection22 '
.22' (
Protect22( /
(22/ 0
taxCode220 7
)227 8
;228 9
var33 
	decrypted33 
=33 
_dataProtection33 '
.33' (
	Unprotect33( 1
(331 2
	encrypted332 ;
)33; <
;33< =
return55 
Json55 
(55 
new55 
{66 	
OriginalValue77 
=77 
taxCode77 #
,77# $
ProtectedValue88 
=88 
	encrypted88 &
,88& '
RecoveredValue99 
=99 
	decrypted99 &
}:: 	
)::	 

;::
 
};; 
}<< Ø.
~C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\AuthorizationController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[		 
	Authorize		 

]		
 
public

 
class

 &
AuthorizationLabController

 '
(

' (
IHttpClientFactory 
httpClientFactory (
)( )
: 

Controller 
{ 
[ 
HttpGet 
] 
public 

async 
Task 
< 
IActionResult #
># $
Index% *
(* +
CancellationToken 
cancellationToken +
)+ ,
{ 
var 
model 
= 
new %
AuthorizationLabViewModel 1
{ 	
Username 
= 
User 
. 
Identity $
?$ %
.% &
Name& *
??+ -
$str. 7
,7 8
Role 
= 
User 
. 
	FindFirst !
(! "

ClaimTypes" ,
., -
Role- 1
)1 2
?2 3
.3 4
Value4 9
??: <
$str= F
} 	
;	 

var 
client 
= 
httpClientFactory 
. 
CreateClient *
(* +
$str+ ;
); <
;< =
await 
ExecuteTest 
( 
client 
, 
model 
, 
$str (
,( )
$str 3
,3 4
cancellationToken   
)   
;   
await"" 
ExecuteTest"" 
("" 
client## 
,## 
model$$ 
,$$ 
$str%% &
,%%& '
$str&& &
,&&& '
cancellationToken'' 
)'' 
;'' 
await)) 
ExecuteTest)) 
()) 
client** 
,** 
model++ 
,++ 
$str,, (
,,,( )
$str-- 3
,--3 4
cancellationToken.. 
).. 
;.. 
await00 
ExecuteTest00 
(00 
client11 
,11 
model22 
,22 
$str33 6
,336 7
$str44 -
,44- .
cancellationToken55 
)55 
;55 
return77 
View77 
(77 
model77 
)77 
;77 
}88 
private:: 
static:: 
async:: 
Task:: 
ExecuteTest:: )
(::) *

HttpClient;; 
client;; 
,;; %
AuthorizationLabViewModel<< !
model<<" '
,<<' (
string== 
testName== 
,== 
string>> 
endpoint>> 
,>> 
CancellationToken?? 
cancellationToken?? +
)??+ ,
{@@ 
tryAA 
{BB 	
usingCC 
varCC 
responseCC 
=CC  
awaitCC! &
clientCC' -
.CC- .
GetAsyncCC. 6
(CC6 7
endpointDD 
,DD 
cancellationTokenEE !
)EE! "
;EE" #
varGG 
contentGG 
=GG 
awaitGG 
responseGG  (
.GG( )
ContentGG) 0
.GG0 1
ReadAsStringAsyncGG1 B
(GGB C
cancellationTokenHH !
)HH! "
;HH" #
modelJJ 
.JJ 
ResultsJJ 
.JJ 
AddJJ 
(JJ 
newJJ !#
AuthorizationTestResultJJ" 9
{KK 
TestNameLL 
=LL 
testNameLL #
,LL# $
EndpointMM 
=MM 
endpointMM #
,MM# $

StatusCodeNN 
=NN 
(NN 
intNN !
)NN! "
responseNN" *
.NN* +

StatusCodeNN+ 5
,NN5 6
StatusDescriptionOO !
=OO" #
responseOO$ ,
.OO, -

StatusCodeOO- 7
.OO7 8
ToStringOO8 @
(OO@ A
)OOA B
,OOB C
ResponsePP 
=PP 
contentPP "
}QQ 
)QQ 
;QQ 
}RR 	
catchSS 
(SS  
HttpRequestExceptionSS #
)SS# $
{TT 	
modelUU 
.UU 
ResultsUU 
.UU 
AddUU 
(UU 
newUU !#
AuthorizationTestResultUU" 9
{VV 
TestNameWW 
=WW 
testNameWW #
,WW# $
EndpointXX 
=XX 
endpointXX #
,XX# $
StatusDescriptionYY !
=YY" #
$strYY$ 6
,YY6 7
ResponseZZ 
=ZZ 
$strZZ G
}[[ 
)[[ 
;[[ 
}\\ 	
catch]] 
(]] !
TaskCanceledException]] $
)]]$ %
when^^ 
(^^ 
!^^ 
cancellationToken^^ $
.^^$ %#
IsCancellationRequested^^% <
)^^< =
{__ 	
model`` 
.`` 
Results`` 
.`` 
Add`` 
(`` 
new`` !#
AuthorizationTestResult``" 9
{aa 
TestNamebb 
=bb 
testNamebb #
,bb# $
Endpointcc 
=cc 
endpointcc #
,cc# $
StatusDescriptiondd !
=dd" #
$strdd$ -
,dd- .
Responseee 
=ee 
$stree 7
}ff 
)ff 
;ff 
}gg 	
}hh 
}ii Å"
yC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\ArrivalsController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
public 
class 
ArrivalsController 
(  
IHttpClientFactory 
httpClientFactory (
,( )
ILogger		 
<		 
ArrivalsController		 
>		 
logger		  &
)		& '
:		( )

Controller		* 4
{

 
[ 
HttpGet 
] 
public 

async 
Task 
< 
IActionResult #
># $
Index% *
(* +
string 
? 
search 
, 
CancellationToken 
cancellationToken +
)+ ,
{ 
var 
model 
= 
new 
ArrivalViewModel (
{ 	
SearchMessage 
= 
search "
} 	
;	 

try 
{ 	
var 
client 
= 
httpClientFactory *
.* +
CreateClient+ 7
(7 8
$str8 G
)G H
;H I
model 
. 
Arrivals 
= 
await 
client 
. 
GetFromJsonAsync -
<- .
List. 2
<2 3 
ArrivalItemViewModel3 G
>G H
>H I
(I J
$str "
," #
cancellationToken %
)% &
??' )
[* +
]+ ,
;, -
} 	
catch 
(  
HttpRequestException #
ex$ &
)& '
{ 	
logger   
.   

LogWarning   
(   
ex    
,    !
$str  " @
)  @ A
;  A B
model!! 
.!! 
Error!! 
=!! 
$str!! 6
;!!6 7
}"" 	
return$$ 
View$$ 
($$ 
model$$ 
)$$ 
;$$ 
}%% 
['' 
HttpPost'' 
]'' 
public)) 

async)) 
Task)) 
<)) 
IActionResult)) #
>))# $
Register))% -
())- .
ArrivalViewModel** 
model** 
,** 
CancellationToken++ 
cancellationToken++ +
)+++ ,
{,, 
try-- 
{.. 	
var// 
client// 
=// 
httpClientFactory// *
.//* +
CreateClient//+ 7
(//7 8
$str//8 G
)//G H
;//H I
var11 
notification11 
=11 
new11 "
{22 
model33 
.33 
Plate33 
,33 
model44 
.44 

DriverName44  
,44  !
model55 
.55 
Message55 
}66 
;66 
using88 
var88 
response88 
=88  
await88! &
client88' -
.88- .
PostAsJsonAsync88. =
(88= >
$str99 
,99 
notification:: 
,:: 
cancellationToken;; !
);;! "
;;;" #
response== 
.== #
EnsureSuccessStatusCode== ,
(==, -
)==- .
;==. /
return?? 
RedirectToAction?? #
(??# $
nameof??$ *
(??* +
Index??+ 0
)??0 1
)??1 2
;??2 3
}@@ 	
catchAA 
(AA  
HttpRequestExceptionAA #
exAA$ &
)AA& '
{BB 	
loggerCC 
.CC 

LogWarningCC 
(CC 
exCC  
,CC  !
$strCC" ?
)CC? @
;CC@ A
modelDD 
.DD 
ErrorDD 
=DD 
$strDD 6
;DD6 7
returnEE 
ViewEE 
(EE 
$strEE 
,EE  
modelEE! &
)EE& '
;EE' (
}FF 	
}GG 
}HH ≥G
xC:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\AccountController.cs
	namespace		 	

PetroDepot		
 
.		 
Web		 
.		 
Controllers		 $
;		$ %
[ 
AllowAnonymous 
] 
public 
class 
AccountController 
( 
IHttpClientFactory 
httpClientFactory (
)( )
: 

Controller 
{ 
[ 
HttpGet 
] 
public 

IActionResult 
Login 
( 
)  
{ 
return 
View 
( 
new 
ApiLoginViewModel )
() *
)* +
)+ ,
;, -
} 
[ 
HttpPost 
] 
[ $
ValidateAntiForgeryToken 
] 
public 

async 
Task 
< 
IActionResult #
># $
Login% *
(* +
ApiLoginViewModel 
model 
,  
CancellationToken 
cancellationToken +
)+ ,
{ 
if 

( 
! 

ModelState 
. 
IsValid 
)  
return 
View 
( 
model 
) 
; 
var 
client 
= 
httpClientFactory   
.   
CreateClient   *
(  * +
$str  + ;
)  ; <
;  < =
try"" 
{## 	
var$$ 
response$$ 
=$$ 
await$$  
client$$! '
.$$' (
PostAsJsonAsync$$( 7
($$7 8
$str%% !
,%%! "
new&& 
{'' 
model(( 
.(( 
Username(( "
,((" #
model)) 
.)) 
Password)) "
}** 
,** 
cancellationToken++ !
)++! "
;++" #
if-- 
(-- 
response-- 
.-- 

StatusCode-- #
==--$ &
System.. 
... 
Net.. 
... 
HttpStatusCode.. )
...) *
Unauthorized..* 6
)..6 7
{// 
model00 
.00 
Error00 
=00 
$str00 =
;00= >
return11 
View11 
(11 
model11 !
)11! "
;11" #
}22 
response44 
.44 #
EnsureSuccessStatusCode44 ,
(44, -
)44- .
;44. /
var66 
login66 
=66 
await66 
response66 &
.66& '
Content66' .
.77 
ReadFromJsonAsync77 "
<77" #
ApiLoginResponse77# 3
>773 4
(774 5
cancellationToken88 %
:88% &
cancellationToken88' 8
)888 9
;889 :
if:: 
(:: 
login:: 
==:: 
null:: 
||::  
string;; 
.;; 
IsNullOrWhiteSpace;; )
(;;) *
login;;* /
.;;/ 0
AccessToken;;0 ;
);;; <
||;;= ?
string<< 
.<< 
IsNullOrWhiteSpace<< )
(<<) *
login<<* /
.<</ 0
Username<<0 8
)<<8 9
||<<: <
string== 
.== 
IsNullOrWhiteSpace== )
(==) *
login==* /
.==/ 0
Role==0 4
)==4 5
)==5 6
{>> 
model?? 
.?? 
Error?? 
=?? 
$str?? @
;??@ A
return@@ 
View@@ 
(@@ 
model@@ !
)@@! "
;@@" #
}AA 
awaitDD 
HttpContextDD 
.DD 
SessionDD %
.DD% &
	LoadAsyncDD& /
(DD/ 0
cancellationTokenDD0 A
)DDA B
;DDB C
HttpContextFF 
.FF 
SessionFF 
.FF  
ClearFF  %
(FF% &
)FF& '
;FF' (
HttpContextHH 
.HH 
SessionHH 
.HH  
	SetStringHH  )
(HH) *
$strII  
,II  !
loginJJ 
.JJ 
AccessTokenJJ !
)JJ! "
;JJ" #
varMM 
claimsMM 
=MM 
newMM 
[MM 
]MM 
{NN 
newOO 
ClaimOO 
(OO 

ClaimTypesOO $
.OO$ %
NameOO% )
,OO) *
loginOO+ 0
.OO0 1
UsernameOO1 9
)OO9 :
,OO: ;
newPP 
ClaimPP 
(PP 

ClaimTypesPP $
.PP$ %
RolePP% )
,PP) *
loginPP+ 0
.PP0 1
RolePP1 5
)PP5 6
}QQ 
;QQ 
varSS 
identitySS 
=SS 
newSS 
ClaimsIdentitySS -
(SS- .
claimsTT 
,TT (
CookieAuthenticationDefaultsUU ,
.UU, - 
AuthenticationSchemeUU- A
)UUA B
;UUB C
varWW 
	principalWW 
=WW 
newWW 
ClaimsPrincipalWW  /
(WW/ 0
identityWW0 8
)WW8 9
;WW9 :
awaitYY 
HttpContextYY 
.YY 
SignInAsyncYY )
(YY) *(
CookieAuthenticationDefaultsZZ ,
.ZZ, - 
AuthenticationSchemeZZ- A
,ZZA B
	principal[[ 
,[[ 
new\\ $
AuthenticationProperties\\ ,
{]] 
IsPersistent^^  
=^^! "
false^^# (
,^^( )

ExpiresUtc__ 
=__  
login__! &
.__& '
	ExpiresAt__' 0
}`` 
)`` 
;`` 
returnbb 
RedirectToActionbb #
(bb# $
$strbb$ +
,bb+ ,
$strbb- 3
)bb3 4
;bb4 5
}cc 	
catchdd 
(dd  
HttpRequestExceptiondd #
)dd# $
{ee 	
modelff 
.ff 
Errorff 
=ff 
$strgg :
;gg: ;
returnii 
Viewii 
(ii 
modelii 
)ii 
;ii 
}jj 	
catchkk 
(kk !
TaskCanceledExceptionkk $
)kk$ %
whenll 
(ll 
!ll 
cancellationTokenll $
.ll$ %#
IsCancellationRequestedll% <
)ll< =
{mm 	
modelnn 
.nn 
Errornn 
=nn 
$stroo 7
;oo7 8
returnqq 
Viewqq 
(qq 
modelqq 
)qq 
;qq 
}rr 	
}ss 
[uu 
	Authorizeuu 
]uu 
[vv 
HttpPostvv 
]vv 
[ww $
ValidateAntiForgeryTokenww 
]ww 
publicxx 

asyncxx 
Taskxx 
<xx 
IActionResultxx #
>xx# $
Logoutxx% +
(xx+ ,
)xx, -
{yy 
HttpContextzz 
.zz 
Sessionzz 
.zz 
Clearzz !
(zz! "
)zz" #
;zz# $
await|| 
HttpContext|| 
.|| 
SignOutAsync|| &
(||& '(
CookieAuthenticationDefaults}} (
.}}( ) 
AuthenticationScheme}}) =
)}}= >
;}}> ?
return 
RedirectToAction 
(  
nameof  &
(& '
Login' ,
), -
)- .
;. /
}
ÄÄ 
private
ÇÇ 
sealed
ÇÇ 
class
ÇÇ 
ApiLoginResponse
ÇÇ )
{
ÉÉ 
public
ÑÑ 
string
ÑÑ 
AccessToken
ÑÑ !
{
ÑÑ" #
get
ÑÑ$ '
;
ÑÑ' (
set
ÑÑ) ,
;
ÑÑ, -
}
ÑÑ. /
=
ÑÑ0 1
$str
ÑÑ2 4
;
ÑÑ4 5
public
ÜÜ 
string
ÜÜ 
	TokenType
ÜÜ 
{
ÜÜ  !
get
ÜÜ" %
;
ÜÜ% &
set
ÜÜ' *
;
ÜÜ* +
}
ÜÜ, -
=
ÜÜ. /
$str
ÜÜ0 2
;
ÜÜ2 3
public
àà 
DateTimeOffset
àà 
	ExpiresAt
àà '
{
àà( )
get
àà* -
;
àà- .
set
àà/ 2
;
àà2 3
}
àà4 5
public
ää 
string
ää 
Username
ää 
{
ää  
get
ää! $
;
ää$ %
set
ää& )
;
ää) *
}
ää+ ,
=
ää- .
$str
ää/ 1
;
ää1 2
public
åå 
string
åå 
Role
åå 
{
åå 
get
åå  
;
åå  !
set
åå" %
;
åå% &
}
åå' (
=
åå) *
$str
åå+ -
;
åå- .
}
çç 
}éé Ê(
~C:\Users\fulvi\Desktop\2027\CyberSecurityUmana\dev\PetroDepot\PetroDepot\PetroDepot.Web\Controllers\AccessControlController.cs
	namespace 	

PetroDepot
 
. 
Web 
. 
Controllers $
;$ %
[ 
	Authorize 

]
 
public		 
class		 #
AccessControlController		 $
:		% &

Controller		' 1
{

 
private 
static 
readonly 
List  
<  !
AccessDocument! /
>/ 0
	Documents1 :
=; <
[ 
new 
AccessDocument 
{ 	
Id 
= 
$num 
, 
DocumentNumber 
= 
$str +
,+ ,
Plate 
= 
$str 
, 

DriverName 
= 
$str &
,& '
Owner 
= 
$str #
,# $
Product 
= 
$str 
, 
Status 
= 
$str 
} 	
,	 

new 
AccessDocument 
{ 	
Id 
= 
$num 
, 
DocumentNumber 
= 
$str +
,+ ,
Plate 
= 
$str 
, 

DriverName 
= 
$str '
,' (
Owner 
= 
$str %
,% &
Product 
= 
$str 
, 
Status   
=   
$str   
}!! 	
,!!	 

new"" 
AccessDocument"" 
{## 	
Id$$ 
=$$ 
$num$$ 
,$$ 
DocumentNumber%% 
=%% 
$str%% +
,%%+ ,
Plate&& 
=&& 
$str&& 
,&& 

DriverName'' 
='' 
$str'' %
,''% &
Owner(( 
=(( 
$str(( #
,((# $
Product)) 
=)) 
$str)) 
,)) 
Status** 
=** 
$str** 
}++ 	
],, 
;,, 
public22 

IActionResult22 
Index22 
(22 
)22  
{33 
var44 
currentUser44 
=44 
User44 
.44 
Identity44 '
?44' (
.44( )
Name44) -
;44- .
var77 
	documents77 
=77 
	Documents77 !
.88 
Where88 
(88 
d88 
=>88 
d88 
.88 
Owner88 
==88  "
currentUser88# .
)88. /
.99 
ToList99 
(99 
)99 
;99 
return;; 
View;; 
(;; 
	documents;; 
);; 
;;; 
}<< 
publicBB 

IActionResultBB 
DetailsBB  
(BB  !
intBB! $
idBB% '
)BB' (
{CC 
varRR 
documentRR 
=RR 
	DocumentsRR  
.RR  !
FirstOrDefaultRR! /
(RR/ 0
dSS 
=>SS 
dSS 
.SS 
IdSS 
==SS 
idSS 
&&SS 
dTT 
.TT 
OwnerTT 
==TT 
UserTT  
.TT  !
IdentityTT! )
!TT) *
.TT* +
NameTT+ /
)TT/ 0
;TT0 1
ifVV 

(VV 
documentVV 
==VV 
nullVV 
)VV 
returnWW 
NotFoundWW 
(WW 
)WW 
;WW 
returnYY 
ViewYY 
(YY 
documentYY 
)YY 
;YY 
}ZZ 
[`` 
HttpPost`` 
]`` 
[aa $
ValidateAntiForgeryTokenaa 
]aa 
[bb 
	Authorizebb 
(bb 
Rolesbb 
=bb 
$strbb #
)bb# $
]bb$ %
publiccc 

IActionResultcc 
Approvecc  
(cc  !
intcc! $
idcc% '
)cc' (
{dd 
varhh 
documenthh 
=hh 
	Documentshh  
.hh  !
FirstOrDefaulthh! /
(hh/ 0
dhh0 1
=>hh2 4
dhh5 6
.hh6 7
Idhh7 9
==hh: <
idhh= ?
)hh? @
;hh@ A
ifjj 

(jj 
documentjj 
==jj 
nulljj 
)jj 
returnkk 
NotFoundkk 
(kk 
)kk 
;kk 
documentmm 
.mm 
Statusmm 
=mm 
$strmm $
;mm$ %
returnoo 
RedirectToActionoo 
(oo  
nameofoo  &
(oo& '
Detailsoo' .
)oo. /
,oo/ 0
newoo1 4
{oo5 6
idoo7 9
}oo: ;
)oo; <
;oo< =
}vv 
}ww 