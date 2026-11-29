import SceneKit
import UIKit

/// Soft HT SoftSealRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJWBlooms(on: root)
        addJJWStems(on: root)
        addJJWLeaves(on: root)
        addJJWBees(on: root)
        addJJWDew(on: root)
        addJJWGrass(on: root)
        addJJWButterfly(on: root)
        addJJWStone(on: root)
        addJJWSoil(on: root)
        addJJWCloth(on: root)
        addJJWBase(on: root)
        addJJWShadow(on: root)
        polishSoftSealRedBarnMossCrestMaterials(on: root)
    }

    private static func addJJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJWStems(on root: SCNNode) {
        if root.childNode(withName: "htJJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJWBees(on root: SCNNode) {
        if root.childNode(withName: "htJJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJWDew(on root: SCNNode) {
        if root.childNode(withName: "htJJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJWStone(on root: SCNNode) {
        if root.childNode(withName: "htJJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJWBase(on root: SCNNode) {
        if root.childNode(withName: "htJJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
