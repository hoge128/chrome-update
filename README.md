# chrome-update

[English](#english) | [日本語](#日本語)

## English

Configuration files that make Chrome prompt users to relaunch after an update. Mac, Windows and Linux use the same settings.

These files only set Chrome policies. Chrome itself shows the notifications, and no background process is added.

| Policy | Current value | Meaning |
|---|---|---|
| `RelaunchNotification` | `1` | `1` = recommended (users can dismiss it), `2` = required (Chrome is relaunched at the deadline) |
| `RelaunchNotificationPeriod` | `259200000` | Notification period in milliseconds (3 days) |

With `2`, unsaved input such as a half-completed form may be lost on relaunch.

### Mac

Set:

```sh
sh mac/install.sh
```

This opens the profile and System Settings > General > Device Management. Double-click the profile there and install it. macOS does not allow this step to be done by command alone.

Undo:

```sh
sudo sh mac/uninstall.sh
```

You can also delete the profile on the Device Management screen. For multiple Macs, distribute `mac/chrome-relaunch.mobileconfig` with MDM.

### Windows

Double-click the file, or run the command in an administrator Command Prompt. Administrator rights are required either way.

Set:

```bat
reg import windows\install.reg
```

Undo:

```bat
reg import windows\uninstall.reg
```

For multiple PCs, distribute the settings with GPO or Intune.

### Linux

Set:

```sh
sudo sh linux/install.sh
```

Undo:

```sh
sudo sh linux/uninstall.sh
```

### Verify

1. Open `chrome://policy` and click "Reload policies".
2. After setting, check that both policies show the values above, with level "Mandatory" and status "OK". After undoing, check that both are gone.

No notification appears unless an update is waiting to be applied, even when the settings are correct.

### Notes

- **Test first:** The files have not been tested on real devices yet. Try one device per OS before a wider rollout.
- **Mac:** Google's documentation does not confirm that a manually installed profile is treated as mandatory. Check the level in `chrome://policy`.
- **Windows:** The registry path `HKLM\SOFTWARE\Policies\Google\Chrome` is the commonly used one, but it was not confirmed in the Google pages listed below.
- **Linux updates:** Chrome is updated through the Google repository added at installation. If system package updates are not running, Chrome is not updated and no notification appears.
- **Chromium on Linux:** Pass the directory to both scripts, for example `sudo sh linux/install.sh /etc/chromium/policies/managed` (`/etc/chromium-browser/policies/managed` for Ubuntu's package).
- **Duplicate policies on Linux:** Do not set the same policy in more than one JSON file. Which one applies is undefined.
- **Changing values:** Edit all three files (`mac/chrome-relaunch.mobileconfig`, `windows/install.reg`, `linux/chrome-relaunch.json`) and reinstall them on each device. The Windows period is hexadecimal: 3 days = `0f731400`, 7 days = `240c8400`.

## 日本語

Chrome の更新後、再起動を促す通知を出すための設定ファイルです。Mac・Windows・Linux で同じ設定を使います。

このファイルは Chrome のポリシーを設定するだけです。通知を出すのは Chrome 本体で、常駐プログラムは追加されません。

| ポリシー | 現在の値 | 意味 |
|---|---|---|
| `RelaunchNotification` | `1` | `1` = 推奨(閉じて先延ばしできる)、`2` = 必須(期限後に強制再起動) |
| `RelaunchNotificationPeriod` | `259200000` | 通知期間(ミリ秒)。3日 |

`2` にすると、再起動時に入力途中のフォームなどが失われる可能性があります。

### Mac の場合

設定:

```sh
sh mac/install.sh
```

プロファイルと「システム設定」→「一般」→「デバイス管理」が開くので、プロファイルをダブルクリックしてインストールします。macOS の仕様上、この操作はコマンドだけでは完了できません。

取り消し:

```sh
sudo sh mac/uninstall.sh
```

「デバイス管理」の画面でプロファイルを削除しても取り消せます。複数台には `mac/chrome-relaunch.mobileconfig` を MDM で配布します。

### Windows の場合

ファイルをダブルクリックするか、管理者のコマンドプロンプトで次を実行します。どちらも管理者権限が必要です。

設定:

```bat
reg import windows\install.reg
```

取り消し:

```bat
reg import windows\uninstall.reg
```

複数台には GPO や Intune で配布します。

### Linux の場合

設定:

```sh
sudo sh linux/install.sh
```

取り消し:

```sh
sudo sh linux/uninstall.sh
```

### 確認

1. `chrome://policy` を開き、「ポリシーを再読み込み」を押します。
2. 2つのポリシーが上の値で表示され、レベルが「必須」、ステータスが「OK」になっていることを確認します。取り消した後は、2つとも表示されなくなっていることを確認します。

適用待ちの更新がない間は、設定が正しくても通知は出ません。

### 注意点

- **先に試す:** まだ実機では試していません。各 OS 1台ずつで確かめてから、残りの端末に広げてください。
- **Mac:** 手動でインストールしたプロファイルが「必須」として扱われることは、Google の資料では確認できていません。`chrome://policy` のレベルを確認してください。
- **Windows:** レジストリの場所 `HKLM\SOFTWARE\Policies\Google\Chrome` は一般に使われているものですが、下記の Google のページでは確認できていません。
- **Linux の更新:** Chrome の更新は、インストール時に追加される Google のリポジトリから届きます。OS 側のパッケージ更新が動いていないと、Chrome は更新されず、通知も出ません。
- **Linux の Chromium:** 両方のスクリプトに保存先を渡してください。例: `sudo sh linux/install.sh /etc/chromium/policies/managed`(Ubuntu のパッケージは `/etc/chromium-browser/policies/managed`)。
- **Linux での重複:** 同じポリシーを複数の JSON ファイルに書かないでください。どちらが使われるかは不定です。
- **値の変更:** 3ファイル(`mac/chrome-relaunch.mobileconfig`、`windows/install.reg`、`linux/chrome-relaunch.json`)をすべて直し、各端末に入れ直してください。Windows の期間は16進数です(3日 = `0f731400`、7日 = `240c8400`)。

## References / 参照元

- [Notify users to restart to apply pending updates (Google)](https://support.google.com/chrome/a/answer/7679871)
- [Manage Chrome updates on Mac (Google)](https://support.google.com/chrome/a/answer/7591084)
- [Manage Chrome updates on Linux (Google)](https://support.google.com/chrome/a/answer/9052345)
- [Mac Quick Start (Chromium)](https://www.chromium.org/administrators/mac-quick-start/)
- [Linux Quick Start (Chromium)](https://www.chromium.org/administrators/linux-quick-start/)
- [Change Device Management settings on Mac (Apple)](https://support.apple.com/guide/mac-help/change-device-management-settings-mh35474/mac)
