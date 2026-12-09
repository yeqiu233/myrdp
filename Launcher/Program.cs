using System;
using System.IO;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;
using System.Diagnostics;
using System.Reflection;
using System.Web.Script.Serialization;
using System.Security.Cryptography;
using System.Windows.Forms;
internal static class Program {
 const string Repo="yeqiu233/myrdp", Name="RDP-Panel.ps1";
 static readonly string Root=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"MyRDP");
 static readonly string Script=Path.Combine(Root,Name), Previous=Path.Combine(Root,Name+".previous"), LogFile=Path.Combine(Root,"launcher.log");
 [STAThread] static int Main() {
  Directory.CreateDirectory(Root);
  try { Seed(); Launch(); return 0; }
  catch(Exception e) { Log(e.ToString()); MessageBox.Show("MyRDP 启动失败。\r\n"+e.Message+"\r\n日志："+LogFile,"MyRDP",MessageBoxButtons.OK,MessageBoxIcon.Error); return 1; }
 }
 static void Seed() {
  if(File.Exists(Script)) return;
  using(Stream s=Assembly.GetExecutingAssembly().GetManifestResourceStream("MyRDP.RDP-Panel.ps1")) {
   if(s==null) throw new Exception("EXE 缺少内置面板源码。");
   string t=Script+".new"; using(FileStream f=File.Create(t)) s.CopyTo(f);
   Validate(t,null); File.Move(t,Script); Log("初始化内置源码");
  }
 }
 static void Update() {
  try {
   ServicePointManager.SecurityProtocol=SecurityProtocolType.Tls12;
   HttpWebRequest q=(HttpWebRequest)WebRequest.Create("https://api.github.com/repos/"+Repo+"/contents/"+Name+"?ref=main");
   q.UserAgent="MyRDP-Launcher"; q.Accept="application/vnd.github+json"; q.Timeout=12000;
   using(HttpWebResponse r=(HttpWebResponse)q.GetResponse())
   using(StreamReader sr=new StreamReader(r.GetResponseStream(),Encoding.UTF8)) {
    var j=new JavaScriptSerializer().DeserializeObject(sr.ReadToEnd()) as System.Collections.Generic.Dictionary<string,object>;
    if(j==null || (string)j["type"]!="file" || (string)j["path"]!=Name || (string)j["encoding"]!="base64") throw new Exception("GitHub 源码元数据无效");
    string blob=Convert.ToString(j["sha"]); int size=Convert.ToInt32(j["size"]);
    if(!Regex.IsMatch(blob,"^[0-9a-fA-F]{40}$") || size<3 || size>900000) throw new Exception("源码大小或哈希格式无效");
    byte[] data=Convert.FromBase64String(Convert.ToString(j["content"]).Replace("\r","").Replace("\n","").Trim());
    if(data.Length!=size || !String.Equals(GitSha(data),blob,StringComparison.OrdinalIgnoreCase)) throw new Exception("Git blob 校验失败");
    if(data[0]!=239 || data[1]!=187 || data[2]!=191) throw new Exception("源码编码无效");
    string text=Encoding.UTF8.GetString(data,3,data.Length-3);
    Match m=Regex.Match(text,@"(?m)^\$script:AppVersion\s*=\s*'(\d+\.\d+\.\d+)'\s*$");
    if(!m.Success) throw new Exception("无法识别远程版本");
    Version remote=new Version(m.Groups[1].Value), local=ReadVersion(Script);
    if(remote<=local) { Log("源码已是最新："+local); return; }
    string temp=Script+".download"; File.WriteAllBytes(temp,data); Validate(temp,remote);
    if(File.Exists(Previous)) File.Delete(Previous);
    File.Replace(temp,Script,Previous); Log("源码更新："+local+" -> "+remote);
   }
  } catch(Exception e) { Log("在线更新失败，使用本地源码："+e.Message); }
 }
 static void Validate(string path,Version expected) {
  byte[] b=File.ReadAllBytes(path);
  if(b.Length<3 || b[0]!=239 || b[1]!=187 || b[2]!=191) throw new Exception("UTF-8 BOM 校验失败");
  Match m=Regex.Match(Encoding.UTF8.GetString(b,3,b.Length-3),@"(?m)^\$script:AppVersion\s*=\s*'(\d+\.\d+\.\d+)'\s*$");
  if(!m.Success || (expected!=null && new Version(m.Groups[1].Value)!=expected)) throw new Exception("源码版本校验失败");
  string escaped=path.Replace("'","''");
  string cmd="$t=$null;$e=$null;[System.Management.Automation.Language.Parser]::ParseFile('"+escaped+"',[ref]$t,[ref]$e)>$null;if($e.Count -gt 0){exit 1}";
  ProcessStartInfo p=new ProcessStartInfo { FileName=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.System),@"WindowsPowerShell\v1.0\powershell.exe"), Arguments="-NoProfile -NonInteractive -WindowStyle Hidden -Command \""+cmd.Replace("\"","\\\"")+"\"", UseShellExecute=false,CreateNoWindow=true,WindowStyle=ProcessWindowStyle.Hidden };
  using(Process x=Process.Start(p)) { if(!x.WaitForExit(20000)){try{x.Kill();}catch{} throw new Exception("PowerShell 语法检查超时");} if(x.ExitCode!=0) throw new Exception("PowerShell 语法检查失败"); }
 }
 static Version ReadVersion(string path) {
  Match m=Regex.Match(File.ReadAllText(path,Encoding.UTF8),@"(?m)^\$script:AppVersion\s*=\s*'(\d+\.\d+\.\d+)'\s*$");
  if(!m.Success) throw new Exception("本地源码版本无效"); return new Version(m.Groups[1].Value);
 }
 static string GitSha(byte[] b) {
  byte[] h=Encoding.ASCII.GetBytes("blob "+b.Length+"\0"), all=new byte[h.Length+b.Length]; Buffer.BlockCopy(h,0,all,0,h.Length); Buffer.BlockCopy(b,0,all,h.Length,b.Length);
  using(SHA1 s=SHA1.Create()) { StringBuilder x=new StringBuilder(); foreach(byte v in s.ComputeHash(all)) x.Append(v.ToString("x2")); return x.ToString(); }
 }
 static void Launch() {
  Log("Offline startup; panel checks updates after opening.");
  string exe=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.System),@"WindowsPowerShell\v1.0\powershell.exe");
  Process.Start(new ProcessStartInfo { FileName=exe,Arguments="-NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -File \""+Script+"\"",UseShellExecute=false,CreateNoWindow=true,WindowStyle=ProcessWindowStyle.Hidden,WorkingDirectory=Root });
  Log("面板已启动");
 }
 static void Log(string s) { try { File.AppendAllText(LogFile,DateTime.Now.ToString("s")+" "+s+Environment.NewLine,Encoding.UTF8); } catch {} }
}