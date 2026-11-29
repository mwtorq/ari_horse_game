import SceneKit
import UIKit

/// Soft HT SoftParadeHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParadeHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYSBlooms(on: root)
        addBYSStems(on: root)
        addBYSLeaves(on: root)
        addBYSBees(on: root)
        addBYSDew(on: root)
        addBYSGrass(on: root)
        addBYSButterfly(on: root)
        addBYSStone(on: root)
        addBYSSoil(on: root)
        addBYSCloth(on: root)
        addBYSBase(on: root)
        addBYSShadow(on: root)
        polishSoftParadeHarnessMossCrestMaterials(on: root)
    }

    private static func addBYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softParadeHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYSStems(on root: SCNNode) {
        if root.childNode(withName: "htBYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softParadeHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softParadeHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYSBees(on root: SCNNode) {
        if root.childNode(withName: "htBYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softParadeHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYSDew(on root: SCNNode) {
        if root.childNode(withName: "htBYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softParadeHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softParadeHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softParadeHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYSStone(on root: SCNNode) {
        if root.childNode(withName: "htBYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softParadeHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softParadeHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softParadeHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYSBase(on root: SCNNode) {
        if root.childNode(withName: "htBYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softParadeHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softParadeHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParadeHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
