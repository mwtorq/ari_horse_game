import SceneKit
import UIKit

/// Soft HT meadowbench accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMeadowBenchLook3D {

    static func applyAll(on root: SCNNode) {
        addSeat(on: root)
        addBack(on: root)
        addLegs(on: root)
        addArms(on: root)
        addCushions(on: root)
        addFlowers(on: root)
        addPath(on: root)
        addLantern(on: root)
        addBook(on: root)
        addHat(on: root)
        addGrass(on: root)
        addShadow(on: root)
        polishMeadowBenchMaterials(on: root)
    

    }
    private static func addSeat(on root: SCNNode) {
        if root.childNode(withName: "htMeadowSeat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowSeat"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.meadowBenchSeat()
        s.position = SCNVector3(p.x - 3.0, 0, p.z + 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addBack(on root: SCNNode) {
        if root.childNode(withName: "htMeadowBack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowBack"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.meadowBenchBack()
        b.position = SCNVector3(p.x - 3.0, 0, p.z + 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addLegs(on root: SCNNode) {
        if root.childNode(withName: "htMeadowLegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowLegs"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let l = GeometryKit3D.meadowBenchLeg(index: i)
            let x: Float = i % 2 == 0 ? -0.7 : 0.7
            let z: Float = i < 2 ? -0.15 : 0.15
            l.position = SCNVector3(p.x - 3.0 + x, 0, p.z + 3.0 + z)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    

    }
    private static func addArms(on root: SCNNode) {
        if root.childNode(withName: "htMeadowArms", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowArms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let a = GeometryKit3D.meadowBenchArm(index: i)
            a.position = SCNVector3(p.x - 3.0 + (i == 0 ? -0.9 : 0.9), 0, p.z + 3.0)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    

    }
    private static func addCushions(on root: SCNNode) {
        if root.childNode(withName: "htMeadowCushions", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowCushions"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let c = GeometryKit3D.meadowBenchCushion(index: i)
            c.position = SCNVector3(p.x - 3.5 + Float(i) * 0.5, 0.45, p.z + 3.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htMeadowFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowFlowers"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let f = GeometryKit3D.meadowBenchFlower(index: i)
            f.position = SCNVector3(p.x - 3.8 + Float(i) * 0.4, 0, p.z + 3.5)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htMeadowPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowPath"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let s = GeometryKit3D.meadowBenchPath(index: i)
            s.position = SCNVector3(p.x - 3.0, 0, p.z + 3.8 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htMeadowLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowLantern"
        let p = WorldCoords3D.place(.wildMeadow)
        let l = GeometryKit3D.meadowBenchLantern()
        l.position = SCNVector3(p.x - 2.0, 0.45, p.z + 3.0)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addBook(on root: SCNNode) {
        if root.childNode(withName: "htMeadowBook", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowBook"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.meadowBenchBook()
        b.position = SCNVector3(p.x - 2.5, 0.48, p.z + 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addHat(on root: SCNNode) {
        if root.childNode(withName: "htMeadowHat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowHat"
        let p = WorldCoords3D.place(.wildMeadow)
        let h = GeometryKit3D.meadowBenchHat()
        h.position = SCNVector3(p.x - 3.5, 0.48, p.z + 3.0)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addGrass(on root: SCNNode) {
        if root.childNode(withName: "htMeadowGrass", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let g = GeometryKit3D.meadowBenchGrass(index: i)
            g.position = SCNVector3(p.x - 3.6 + Float(i) * 0.4, 0, p.z + 2.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htMeadowShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.meadowBenchShadow()
        s.position = SCNVector3(p.x - 3.0, 0.01, p.z + 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishMeadowBenchMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htMeadowSeat",
            "htMeadowBack",
            "htMeadowLegs",
            "htMeadowArms",
            "htMeadowCushions",
            "htMeadowFlowers",
            "htMeadowPath",
            "htMeadowLantern",
            "htMeadowBook",
            "htMeadowHat",
            "htMeadowGrass",
            "htMeadowShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
