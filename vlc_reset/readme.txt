Developer:Patrick
Twitch channel in witch this program is actively being used WaveLounge or https://www.twitch.tv/wavelounge (this stream runs on a laptop specifically ThinkPad T420's)
Open stream_sentinel (mainfile)

Instructions and Information
This program is used for low-end computers that run video files for a long period of time (vlc source files found in OBS) for low-end devices it can be a heavy task to run the file for a long period of time eventually the stream begins to lag and audio starts to shutter even if you try to lower computer settings it will still shutter for awhile
I recommend in using at least 8gb of ram and make sure your OBS and windows settings are set to the lovest (note this runnable file wont solve any related issue if your stream shutters this file specifically helps in resseting VLC Video Source found in OBS and possibly other platforms

How It works?
The script runs in the background of the stream and resets VLC Video Source along with its audio source every 30 minutes (this can be adjusted in the main file) pretty much making the stream runs smoother 

Important:In order to modify the file or change any settings you need to right click on the main .bat file and press edit in notepad if you done it correctly it should open the main code in the notepad NOTE:DO NOT MODIFY OTHER SETTINGS by doing soo you risk the script failing to reset VLC (eventually crashing the stream or the computer itself)

MAKE SURE THE CODE .bat file IS RUNNING WITH ADMINISTRATOR OTHERWISE THE CODE MIGHT FAIL TO START PROPERLY

Main Settings:When Notepad is open look for text that says "YOUR_CHANNEL_NAME" and replace this text with your main channel name (make sure OBS or compatible streaming software with VLC Video Source are available to go live NOTE this code was tested on OBS code tweaking might be needed)

You can modify safe Temp that the code will run on where it says "SAFE_TEMP=69" modify the value with your desiered CPU temp Note:Restart might be needed for new CPU temp value)

You can modify the main url here: streamlink "twitch.tv/%CH_NAME%" only modify main url twitch.tv for something else like youtube.com or something else Note:In this section only the twitch.tv section should get modified if youre streaming on a different platform

You can modify the file run time by default is set to 30 minutes:--run-time=1800       modify 1800 with a different value this value indicates how often the code will run in the background the value is in seconds modify this based on how often VLC needs to reset many computers only require at 30min but this depends on multiple factors


set "VLC_PATH=C:\Program Files\VideoLAN\VLC\vlc.exe"
set "OBS_DIR=C:\Program Files\obs-studio\bin\64bit"
Modify the directories based on where OBS and VLC is located on your computer Note:The code might not run properly if the directory isn't the same where you installed obs and VLC make sure the directories match before running


set "OBS_EXE=obs64.exe"
Modify this and the directory names only if you wish to change the main streaming software the code will look for


Thats it once you run the code with administrator priveleges obs should start streaming automatically if the CPU temp is set at proper temp the code will reset VLC every ... set amount minutes 

ThankYou and if the code works i highly apriciate if you checkout WaveLounge on Twitch.GoodLuck Streaming
