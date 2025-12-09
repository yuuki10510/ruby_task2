JANKEN_HANDS = ["グー", "チョキ", "パー"]
DIRECTIONS = ["上", "右", "下", "左"]

def get_player_input(type)
  loop do
    if type == :janken
      puts "じゃんけんの手を選んでください → 0:グー 1:チョキ 2:パー"
    else
      puts "方向を選んでください → 0:上 1:右 2:下 3:左"
    end

    input = gets.to_i

    if type == :janken && (0..2).include?(input)
      return input
    elsif type == :hoi && (0..3).include?(input)
      return input
    else
      puts "不正な値です。0~#{type == :janken ? 2 : 3} の数字を入力してください。"
    end
  end
end

def judge_janken(player, enemy)
  if player == enemy
    :draw
  elsif (player == 0 && enemy == 1) || (player == 1 && enemy == 2) || (player == 2 && enemy == 0)
    :win
  else
    :lose
  end
end

loop do
  puts "\n=== じゃんけん ==="
  player_hand = get_player_input(:janken)
  enemy_hand = rand(3)

  puts "あなた：#{JANKEN_HANDS[player_hand]}"
  puts "相手　：#{JANKEN_HANDS[enemy_hand]}"

  result = judge_janken(player_hand, enemy_hand)

  if result == :draw
    puts "あいこです。もう一度！"
    next
  end

  attacker = result == :win ? "あなた" : "相手"
  defender = result == :win ? "相手" : "あなた"

  puts "\n#{attacker} の攻撃！（指をさす方向を選びます）"
  puts "#{defender} は顔を向ける方向を選びます"

  attacker_direction = attacker == "あなた" ? get_player_input(:hoi) : rand(4)
  defender_direction = defender == "あなた" ? get_player_input(:hoi) : rand(4)

  puts "#{attacker}：#{DIRECTIONS[attacker_direction]} を指差した！"
  puts "#{defender}：#{DIRECTIONS[defender_direction]} を向いた！"

  if attacker_direction == defender_direction
    puts "\n★==============================★"
    puts "  #{attacker} の勝利！！"
    puts "★==============================★"
    break
  else
    puts "\n勝負はつきませんでした。もう一度 じゃんけん！"
  end
end