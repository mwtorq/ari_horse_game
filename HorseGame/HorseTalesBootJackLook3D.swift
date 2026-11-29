import SceneKit
import UIKit

/// Soft HT bootjack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBootJackLook3D {

    static func applyAll(on root: SCNNode) {
        addBase(on: root)
        addV(on: root)
        addHeel(on: root)
        addBoots(on: root)
        addScraper(on: root)
        addMat(on: root)
        addMud(on: root)
        addSocks(on: root)
        addPeg(on: root)
        addSpurs(on: root)
        addLantern(on: root)
        addShadow(on: root)
        polishBootJackMaterials(on: root)
    

    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htBootJackBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.bootJackBase()
        b.position = SCNVector3(p.x - 1.0, 0, p.z - 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addV(on root: SCNNode) {
        if root.childNode(withName: "htBootJackV", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackV"
        let p = WorldCoords3D.place(.barn)
        let v = GeometryKit3D.bootJackVNotch()
        v.position = SCNVector3(p.x - 1.0, 0, p.z - 2.5)
        group.addChildNode(v)
        root.addChildNode(group)
    

    }
    private static func addHeel(on root: SCNNode) {
        if root.childNode(withName: "htBootJackHeel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackHeel"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.bootJackHeelPlate()
        h.position = SCNVector3(p.x - 1.0, 0.1, p.z - 2.35)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addBoots(on root: SCNNode) {
        if root.childNode(withName: "htBootJackBoots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackBoots"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.bootJackStandingBoot(index: i)
            b.position = SCNVector3(p.x - 1.4 + Float(i) * 0.25, 0, p.z - 2.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addScraper(on root: SCNNode) {
        if root.childNode(withName: "htBootJackScraper", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackScraper"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.bootJackScraper()
        s.position = SCNVector3(p.x - 0.6, 0, p.z - 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htBootJackMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackMat"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.bootJackMudMat()
        m.position = SCNVector3(p.x - 1.0, 0, p.z - 2.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addMud(on root: SCNNode) {
        if root.childNode(withName: "htBootJackMud", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackMud"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let m = GeometryKit3D.bootJackMudClump(index: i)
            m.position = SCNVector3(p.x - 1.2 + Float(i) * 0.2, 0.01, p.z - 2.2)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    

    }
    private static func addSocks(on root: SCNNode) {
        if root.childNode(withName: "htBootJackSocks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackSocks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.bootJackSock(index: i)
            s.position = SCNVector3(p.x - 0.7 + Float(i) * 0.12, 0.02, p.z - 2.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addPeg(on root: SCNNode) {
        if root.childNode(withName: "htBootJackPeg", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackPeg"
        let p = WorldCoords3D.place(.barn)
        let peg = GeometryKit3D.bootJackPeg()
        peg.position = SCNVector3(p.x - 0.4, 0, p.z - 2.8)
        group.addChildNode(peg)
        root.addChildNode(group)
    

    }
    private static func addSpurs(on root: SCNNode) {
        if root.childNode(withName: "htBootJackSpurs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackSpurs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.bootJackSpur(index: i)
            s.position = SCNVector3(p.x - 0.4, 0.5 + Float(i) * 0.2, p.z - 2.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htBootJackLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackLantern"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.bootJackLantern()
        l.position = SCNVector3(p.x - 0.4, 0.85, p.z - 2.8)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBootJackShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootJackShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.bootJackShadow()
        s.position = SCNVector3(p.x - 1.0, 0.01, p.z - 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishBootJackMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htBootJackBase",
            "htBootJackV",
            "htBootJackHeel",
            "htBootJackBoots",
            "htBootJackScraper",
            "htBootJackMat",
            "htBootJackMud",
            "htBootJackSocks",
            "htBootJackPeg",
            "htBootJackSpurs",
            "htBootJackLantern",
            "htBootJackShadow",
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
