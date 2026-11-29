import SceneKit
import UIKit

/// Soft HT SoftMalachiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMalachiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbqBlooms(on: root)
        addDbqStems(on: root)
        addDbqLeaves(on: root)
        addDbqBees(on: root)
        addDbqDew(on: root)
        addDbqGrass(on: root)
        addDbqButterfly(on: root)
        addDbqStone(on: root)
        addDbqSoil(on: root)
        addDbqCloth(on: root)
        addDbqBase(on: root)
        addDbqShadow(on: root)
        polishSoftMalachiteMossCrestMaterials(on: root)
    }

    private static func addDbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMalachiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbqStems(on root: SCNNode) {
        if root.childNode(withName: "htDbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMalachiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMalachiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbqBees(on root: SCNNode) {
        if root.childNode(withName: "htDbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMalachiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbqDew(on root: SCNNode) {
        if root.childNode(withName: "htDbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMalachiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMalachiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMalachiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbqStone(on root: SCNNode) {
        if root.childNode(withName: "htDbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMalachiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMalachiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMalachiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbqBase(on root: SCNNode) {
        if root.childNode(withName: "htDbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMalachiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMalachiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMalachiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
