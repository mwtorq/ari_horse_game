import SceneKit
import UIKit

/// Soft HT SoftBuggyHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuggyHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYXBlooms(on: root)
        addBYXStems(on: root)
        addBYXLeaves(on: root)
        addBYXBees(on: root)
        addBYXDew(on: root)
        addBYXGrass(on: root)
        addBYXButterfly(on: root)
        addBYXStone(on: root)
        addBYXSoil(on: root)
        addBYXCloth(on: root)
        addBYXBase(on: root)
        addBYXShadow(on: root)
        polishSoftBuggyHarnessMossCrestMaterials(on: root)
    }

    private static func addBYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuggyHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYXStems(on root: SCNNode) {
        if root.childNode(withName: "htBYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuggyHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuggyHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYXBees(on root: SCNNode) {
        if root.childNode(withName: "htBYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuggyHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYXDew(on root: SCNNode) {
        if root.childNode(withName: "htBYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuggyHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuggyHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuggyHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYXStone(on root: SCNNode) {
        if root.childNode(withName: "htBYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuggyHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuggyHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuggyHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYXBase(on root: SCNNode) {
        if root.childNode(withName: "htBYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuggyHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuggyHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuggyHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
