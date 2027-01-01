#Requires -Module Pester

Describe 'Find-PhoneNumber' {
    BeforeAll {
        $text = "+12024561111 some text. +441174960123 more text and other things. +34612934213 more numbers +33476804255. Last NumberFormat


        Some spaces +442024561111"

        $numbers = @("+12024561111","+441174960123","+34612934213","+33476804255","+442024561111")
    }

    It 'From Pipe' {

        ($text | Find-PhoneNumber).Rawstring |  Should -Be $numbers
    }

    It 'Named Parameter' {

        (Find-PhoneNumber -Text $text).Rawstring |  Should -Be $numbers
    }

    It 'From Pipe by name' {

        ([pscustomobject]@{ Text = $text } | Find-PhoneNumber).Rawstring |  Should -Be $numbers
    }

    It 'From Pipe by name with Leniency' {
        (Find-PhoneNumber -Text $text -Leniency EXACT_GROUPING | Find-PhoneNumber).Rawstring |  Should -Be $numbers[0..3]
    }
}