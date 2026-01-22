# Commit 1: Initial code with a class
mkdir -p src/com/old
cat > src/com/old/MyClass.java << 'EOF'
package com.old;
public class MyClass {
    public void doSomething() {
        System.out.println("Hello");
    }
}
EOF
git add . && git commit -m "Initial commit"

# Commit 2: Pure Move Class refactoring (this SHOULD match)
mkdir -p src/com/newpackage
git mv src/com/old/MyClass.java src/com/newpackage/MyClass.java
# Update package declaration
sed -i '' 's/package com.old;/package com.newpackage;/' src/com/newpackage/MyClass.java
git add . && git commit -m "Move class to new package"
