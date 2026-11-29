import SceneKit
import UIKit

/// Soft HT SoftTowelClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTowelClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJWBlooms(on: root)
        addCJWStems(on: root)
        addCJWLeaves(on: root)
        addCJWBees(on: root)
        addCJWDew(on: root)
        addCJWGrass(on: root)
        addCJWButterfly(on: root)
        addCJWStone(on: root)
        addCJWSoil(on: root)
        addCJWCloth(on: root)
        addCJWBase(on: root)
        addCJWShadow(on: root)
        polishSoftTowelClampMossCrestMaterials(on: root)
    }

    private static func addCJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTowelClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJWStems(on root: SCNNode) {
        if root.childNode(withName: "htCJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTowelClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTowelClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJWBees(on root: SCNNode) {
        if root.childNode(withName: "htCJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTowelClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJWDew(on root: SCNNode) {
        if root.childNode(withName: "htCJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTowelClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTowelClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTowelClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJWStone(on root: SCNNode) {
        if root.childNode(withName: "htCJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTowelClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTowelClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTowelClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJWBase(on root: SCNNode) {
        if root.childNode(withName: "htCJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTowelClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTowelClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTowelClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
