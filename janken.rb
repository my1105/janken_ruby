loop do
  puts "---------------------------"
  puts "じゃんけん..."
  puts "0(グー)1(チョキ)2(パー)3(戦わない)"

  player_hand = gets.to_i

  if player_hand < 0 || player_hand > 3
    puts "0〜3の数字を入力してください"
    next
  end

  if player_hand == 3
    puts "ゲームを終了します"
    break
  end

  enemy_hand = rand(3)

  hands = ["グー", "チョキ", "パー"]

  puts "ホイ！"
  puts "---------------------------"
  puts "あなた: #{hands[player_hand]}を出しました"
  puts "相手: #{hands[enemy_hand]}を出しました"

  if player_hand == enemy_hand
    puts "あいこで..."
    next
  end

  if (player_hand == 0 && enemy_hand == 1) ||
     (player_hand == 1 && enemy_hand == 2) ||
     (player_hand == 2 && enemy_hand == 0)
    puts "あなたが勝ちました"
    winner = "player"
  else
    puts "あなたが負けました"
    winner = "enemy"
  end

  puts "あっち向いて〜"
  puts "0(上)1(下)2(左)3(右)"

  player_direction = gets.to_i

  if player_direction < 0 || player_direction > 3
    puts "0〜3の数字を入力してください"
    next
  end

  enemy_direction = rand(4)
  directions = ["上", "下", "左", "右"]

  puts "ホイ！"
  puts "---------------------------"
  puts "あなた: #{directions[player_direction]}"
  puts "相手: #{directions[enemy_direction]}"

  if player_direction == enemy_direction
    if winner == "player"
      puts "あなたの勝利です！"
    else
      puts "あなたの敗北です！"
    end
    break
  else
    puts "じゃんけん..."
  end
end