import SceneKit
import UIKit

/// Soft HT SoftHardRedWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardRedWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEiiBlooms(on: root)
        addEiiStems(on: root)
        addEiiLeaves(on: root)
        addEiiBees(on: root)
        addEiiDew(on: root)
        addEiiGrass(on: root)
        addEiiButterfly(on: root)
        addEiiStone(on: root)
        addEiiSoil(on: root)
        addEiiCloth(on: root)
        addEiiBase(on: root)
        addEiiShadow(on: root)
        polishSoftHardRedWheatCrestMaterials(on: root)
    }

    private static func addEiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardRedWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiiStems(on root: SCNNode) {
        if root.childNode(withName: "htEiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardRedWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardRedWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEiiBees(on root: SCNNode) {
        if root.childNode(withName: "htEiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardRedWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiiDew(on root: SCNNode) {
        if root.childNode(withName: "htEiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardRedWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardRedWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardRedWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiiStone(on root: SCNNode) {
        if root.childNode(withName: "htEiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardRedWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHardRedWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHardRedWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiiBase(on root: SCNNode) {
        if root.childNode(withName: "htEiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHardRedWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHardRedWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardRedWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
