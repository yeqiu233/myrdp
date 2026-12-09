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
  string temp=Script+".seed-"+Guid.NewGuid().ToString("N");
  try {
   using(Stream stream=Assembly.GetExecutingAssembly().GetManifestResourceStream("MyRDP.RDP-Panel.ps1")) {
    if(stream==null) throw new Exception("Embedded panel missing.");
    using(FileStream f=File.Create(temp)) stream.CopyTo(f);
   }
   Version embedded=ReadVersion(temp);
   string marker=Path.Combine(Root,"launcher-"+embedded.ToString()+".initialized");
   if(!File.Exists(Script)) {
    Validate(temp,embedded); File.Move(temp,Script); Log("Initialized embedded panel"); File.WriteAllText(marker,"ok"); return;
   }
   bool initialized=File.Exists(marker);
   Version current;
   try { current=ReadVersion(Script); }
   catch {
    if(File.Exists(Previous)) {
     Validate(Previous,null); File.Copy(Previous,Script,true); current=ReadVersion(Script); Log("Recovered previous panel");
    } else {
     Validate(temp,embedded); File.Replace(temp,Script,Previous); File.WriteAllText(marker,"ok"); return;
    }
   }
   if(!initialized && current<embedded && MessageBox.Show("Install the panel bundled with this launcher ("+embedded+")? Your saved settings are kept.","MyRDP",MessageBoxButtons.YesNo,MessageBoxIcon.Question)==DialogResult.Yes) {
    Validate(temp,embedded); File.Replace(temp,Script,Previous); Log("Installed bundled panel "+embedded);
   }
   if(!initialized) File.WriteAllText(marker,"ok");
  } finally { if(File.Exists(temp)) File.Delete(temp); }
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
  byte[] b=File.ReadAllBytes(path);
  if(b.Length<3 || b.Length>900000 || b[0]!=239 || b[1]!=187 || b[2]!=191) throw new Exception("Invalid local panel encoding or size");
  Match m=Regex.Match(Encoding.UTF8.GetString(b,3,b.Length-3),@"(?m)^\$script:AppVersion\s*=\s*'(\d+\.\d+\.\d+)'\s*$");
  if(!m.Success) throw new Exception("Invalid local panel version"); return new Version(m.Groups[1].Value);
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