import SceneKit
import UIKit

/// Soft HT SoftTideFlagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTideFlagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTleBlooms(on: root)
        addTleStems(on: root)
        addTleLeaves(on: root)
        addTleBees(on: root)
        addTleDew(on: root)
        addTleGrass(on: root)
        addTleButterfly(on: root)
        addTleStone(on: root)
        addTleSoil(on: root)
        addTleCloth(on: root)
        addTleBase(on: root)
        addTleShadow(on: root)
        polishSoftTideFlagMossCrestMaterials(on: root)
    }

    private static func addTleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTideFlagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTleStems(on root: SCNNode) {
        if root.childNode(withName: "htTleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTideFlagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTideFlagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTleBees(on root: SCNNode) {
        if root.childNode(withName: "htTleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTideFlagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTleDew(on root: SCNNode) {
        if root.childNode(withName: "htTleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTideFlagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTleGrass(on root: SCNNode) {
        if root.childNode(withName: "htTleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTideFlagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTideFlagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTleStone(on root: SCNNode) {
        if root.childNode(withName: "htTleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTideFlagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTleSoil(on root: SCNNode) {
        if root.childNode(withName: "htTleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTideFlagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTleCloth(on root: SCNNode) {
        if root.childNode(withName: "htTleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTideFlagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTleBase(on root: SCNNode) {
        if root.childNode(withName: "htTleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTideFlagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTleShadow(on root: SCNNode) {
        if root.childNode(withName: "htTleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTleShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTideFlagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTideFlagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
