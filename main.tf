provider "aws" {
  region = "ap-south-1"
  alias = "primary"

}

provider "aws "{
    region = "us-west-1"
    alias = "destory_recovery"

}

resource "aws_instance" "primary" {
    ami = "ami-1248251515f"
    vpc_security_group_ids = "id cccfnkfnm"

    instance_type = "t2.micro"
    tags = {
    name = "vpc_new"
    
}
    
} 


provider "valut" {
    address = "http://12251"
    token = ""
}

resource "vault_mount" "keyvault" {
    path = "secert"
    type = "kv"

}


terraform apply -replace = "aws_instance.web"


terrafrom destory -target="aws_instance" "web"

terrform replace --target="aws_instance.web"


terraform init
terrafrom validate
teeraform fmt

terraform destroy

terrafrom app -var-file="dev.tfvars"


terrafrom import aws_vpc.<name> <cpv.id>


terrform taint aws_instance.my_vm_1




resource "aws_vpc" "web" {
    cidr_block = "10.0.0.0/16"
    
    tags = {
        name = "web1"


    }
     depends_on = [aws_vpc.aws]
}






resource "aws_route_table" "default" {
    vpc_id = aws_vpc.base.id
}



resource "aws_subnet" "web" {
    vpc_id = aws_vpc.base.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "ap-south-1a"
  
   depends_on = [aws_vpc.web]

}

web_security_group = {
    name = "web1"
    ingress_rules = [{
        cidr_ipv4 = "0.0.0.0/0"
        from_port = 80
        ip_protocol = "tcp"
        to_port = "80"
    }]
}


