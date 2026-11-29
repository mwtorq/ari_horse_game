import SceneKit
import UIKit

/// Soft HT SoftJumpWallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpWallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEDBlooms(on: root)
        addHEDStems(on: root)
        addHEDLeaves(on: root)
        addHEDBees(on: root)
        addHEDDew(on: root)
        addHEDGrass(on: root)
        addHEDButterfly(on: root)
        addHEDStone(on: root)
        addHEDSoil(on: root)
        addHEDCloth(on: root)
        addHEDBase(on: root)
        addHEDShadow(on: root)
        polishSoftJumpWallBarnMossCrestMaterials(on: root)
    }

    private static func addHEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpWallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEDStems(on root: SCNNode) {
        if root.childNode(withName: "htHEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpWallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpWallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEDBees(on root: SCNNode) {
        if root.childNode(withName: "htHEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpWallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEDDew(on root: SCNNode) {
        if root.childNode(withName: "htHEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpWallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpWallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpWallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEDStone(on root: SCNNode) {
        if root.childNode(withName: "htHEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpWallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpWallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpWallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEDBase(on root: SCNNode) {
        if root.childNode(withName: "htHEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpWallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpWallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpWallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
