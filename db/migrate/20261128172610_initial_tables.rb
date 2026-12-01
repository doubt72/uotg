# frozen_string_literal: true

class InitialTables < ActiveRecord::Migration[7.0]
  def change # rubocop:disable Metrics/MethodLength, Metrics/AbcSize
    create_table :users do |t|
      t.string :username, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :confirmation_code
      t.boolean :verified, default: false, null: false
      t.string :recovery_code
      t.datetime :recovery_code_expires
      t.boolean :developer, null: false, default: false
      t.boolean :admin, null: false, default: false
      t.boolean :banned, null: false, default: false
      t.boolean :notifications, null: false, default: true

      t.timestamps
    end

    create_table :games do |t|
      t.references :owner, null: false, foreign_key: { to_table: :users }
      t.references :player_one, foreign_key: { to_table: :users }
      t.references :player_two, foreign_key: { to_table: :users }
      t.references :current_player, foreign_key: { to_table: :users }
      t.references :winner, foreign_key: { to_table: :users }
      t.bigint :last_action_id

      t.string :name, null: false
      t.string :scenario, null: false
      t.string :scenario_version, null: false
      t.integer :status, null: false, default: 0
      t.jsonb :metadata
      t.boolean :needs_turn_notification, null: false, default: false

      t.timestamps
    end

    create_table :messages do |t|
      t.references :user, foreign_key: true
      t.references :game, foreign_key: { on_delete: :cascade }

      t.string :value, null: false

      # Messages are effectively write-only, not user-modifiable
      t.datetime :created_at, null: false
    end

    create_table :game_actions do |t|
      t.references :game, foreign_key: { on_delete: :cascade }, null: false
      t.references :user, foreign_key: true
      t.jsonb :data, null: false
      t.integer :player, null: false, default: 1
      t.integer :sequence, null: false
      t.boolean :undone, null: false, default: false

      t.datetime :updated_at, null: false
      t.datetime :created_at, null: false
    end

    create_table :ratings do |t|
      t.references :user, foreign_key: true, null: false
      t.string :scenario, null: false
      t.integer :rating, null: false

      t.timestamps
    end

    create_table :scenario_versions do |t|
      t.string :scenario, null: false
      t.string :version, null: false
      # Not bothering to support jsonb, this is just being passed through to FE
      t.string :data, null: false
    end

    add_index :users, :id
    add_index :users, :username
    add_index :users, :email

    add_index :games, :id
    add_index :games, :scenario
    add_index :games, :last_action_id
    add_index :games, %i[status needs_turn_notification]
    add_index :games, :created_at
    add_index :games, :updated_at

    add_index :messages, :id
    add_index :messages, :created_at

    add_index :game_actions, :id
    add_index :game_actions, :created_at
    add_index :game_actions, %i[sequence game_id], unique: true
    add_foreign_key :games, :game_actions, column: :last_action_id,
                                           foreign_key: { to_table: :game_actions }

    add_index :ratings, :scenario
    add_index :ratings, %i[user_id scenario], unique: true

    add_index :scenario_versions, %i[scenario version], unique: true
  end
end
