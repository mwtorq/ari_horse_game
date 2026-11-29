import SceneKit
import UIKit

/// Soft HT SoftNeedleRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMueBlooms(on: root)
        addMueStems(on: root)
        addMueLeaves(on: root)
        addMueBees(on: root)
        addMueDew(on: root)
        addMueGrass(on: root)
        addMueButterfly(on: root)
        addMueStone(on: root)
        addMueSoil(on: root)
        addMueCloth(on: root)
        addMueBase(on: root)
        addMueShadow(on: root)
        polishSoftNeedleRockMossCrestMaterials(on: root)
    }

    private static func addMueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMueStems(on root: SCNNode) {
        if root.childNode(withName: "htMueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMueBees(on root: SCNNode) {
        if root.childNode(withName: "htMueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMueDew(on root: SCNNode) {
        if root.childNode(withName: "htMueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMueGrass(on root: SCNNode) {
        if root.childNode(withName: "htMueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMueStone(on root: SCNNode) {
        if root.childNode(withName: "htMueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMueSoil(on root: SCNNode) {
        if root.childNode(withName: "htMueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMueCloth(on root: SCNNode) {
        if root.childNode(withName: "htMueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMueBase(on root: SCNNode) {
        if root.childNode(withName: "htMueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMueShadow(on root: SCNNode) {
        if root.childNode(withName: "htMueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMueShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
