import SceneKit
import UIKit

/// Soft HT SoftFonioCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFonioCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLhhBlooms(on: root)
        addLhhStems(on: root)
        addLhhLeaves(on: root)
        addLhhBees(on: root)
        addLhhDew(on: root)
        addLhhGrass(on: root)
        addLhhButterfly(on: root)
        addLhhStone(on: root)
        addLhhSoil(on: root)
        addLhhCloth(on: root)
        addLhhBase(on: root)
        addLhhShadow(on: root)
        polishSoftFonioCrestMaterials(on: root)
    }

    private static func addLhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFonioCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhhStems(on root: SCNNode) {
        if root.childNode(withName: "htLhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFonioCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFonioCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLhhBees(on root: SCNNode) {
        if root.childNode(withName: "htLhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFonioCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhhDew(on root: SCNNode) {
        if root.childNode(withName: "htLhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFonioCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htLhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFonioCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFonioCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhhStone(on root: SCNNode) {
        if root.childNode(withName: "htLhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFonioCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htLhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFonioCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htLhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFonioCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhhBase(on root: SCNNode) {
        if root.childNode(withName: "htLhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFonioCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htLhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFonioCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFonioCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
