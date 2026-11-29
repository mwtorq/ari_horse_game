import SceneKit
import UIKit

/// Soft HT SoftNeedleCushionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleCushionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUniBlooms(on: root)
        addUniStems(on: root)
        addUniLeaves(on: root)
        addUniBees(on: root)
        addUniDew(on: root)
        addUniGrass(on: root)
        addUniButterfly(on: root)
        addUniStone(on: root)
        addUniSoil(on: root)
        addUniCloth(on: root)
        addUniBase(on: root)
        addUniShadow(on: root)
        polishSoftNeedleCushionMossCrestMaterials(on: root)
    }

    private static func addUniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleCushionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUniStems(on root: SCNNode) {
        if root.childNode(withName: "htUniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleCushionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleCushionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUniBees(on root: SCNNode) {
        if root.childNode(withName: "htUniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleCushionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUniDew(on root: SCNNode) {
        if root.childNode(withName: "htUniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleCushionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUniGrass(on root: SCNNode) {
        if root.childNode(withName: "htUniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleCushionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleCushionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUniStone(on root: SCNNode) {
        if root.childNode(withName: "htUniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleCushionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUniSoil(on root: SCNNode) {
        if root.childNode(withName: "htUniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleCushionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUniCloth(on root: SCNNode) {
        if root.childNode(withName: "htUniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleCushionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUniBase(on root: SCNNode) {
        if root.childNode(withName: "htUniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleCushionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUniShadow(on root: SCNNode) {
        if root.childNode(withName: "htUniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUniShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleCushionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleCushionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
