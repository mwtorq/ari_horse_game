import SceneKit
import UIKit

/// Soft HT SoftJumpAscendBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpAscendBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEWBlooms(on: root)
        addHEWStems(on: root)
        addHEWLeaves(on: root)
        addHEWBees(on: root)
        addHEWDew(on: root)
        addHEWGrass(on: root)
        addHEWButterfly(on: root)
        addHEWStone(on: root)
        addHEWSoil(on: root)
        addHEWCloth(on: root)
        addHEWBase(on: root)
        addHEWShadow(on: root)
        polishSoftJumpAscendBarnMossCrestMaterials(on: root)
    }

    private static func addHEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpAscendBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEWStems(on root: SCNNode) {
        if root.childNode(withName: "htHEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpAscendBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpAscendBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEWBees(on root: SCNNode) {
        if root.childNode(withName: "htHEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpAscendBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEWDew(on root: SCNNode) {
        if root.childNode(withName: "htHEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpAscendBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpAscendBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpAscendBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEWStone(on root: SCNNode) {
        if root.childNode(withName: "htHEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpAscendBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpAscendBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpAscendBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEWBase(on root: SCNNode) {
        if root.childNode(withName: "htHEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpAscendBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpAscendBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpAscendBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
