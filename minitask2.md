```mermaid

erDiagram

e_wallet {
    string id           pk
    string account_id   fk
    int balance
}

transaction_history{
    string id           pk
    string e_wallet_id  fk
    int amount
    int balance_before
    int balance_after
}

account {
    string id           pk
    string username
}

e_wallet    ||--o{  transaction_history : " "
account     ||--||  e_wallet            : " "

```