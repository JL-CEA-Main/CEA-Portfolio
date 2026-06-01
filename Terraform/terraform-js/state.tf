terraform {
    backend "s3"{
        bucket = "jl-my-tf-website-state"
        key    = "global/s3/terraform.tfstate"
        region = "us-east-1"
        use_lockfile = true
    }
}
