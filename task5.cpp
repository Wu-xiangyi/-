#include <bits/stdc++.h>
using namespace std;

class Person {
private:
	string name;
	int age;
	bool nameDefined = false;
	bool ageDefined = false;
	
public:
	void setName(const string& n) {
		name = n;
		nameDefined = true;
	}
	
	void setAge(int a) {
		age = a;
		ageDefined = true;
	}
	
	string getName() const {
		return name;
	}
	
	int getAge() const {
		return age;
	}
	
	bool isSetName() const { return nameDefined; }
	bool isSetAge() const { return ageDefined; }
	
	void clearName() { nameDefined = false; }
	void clearAge() { ageDefined = false; }
};

int main()
{
	
	return 0;
}

