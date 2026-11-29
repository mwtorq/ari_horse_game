import SceneKit
import UIKit

/// Soft HT SoftInkWellBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkWellBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLWBlooms(on: root)
        addJLWStems(on: root)
        addJLWLeaves(on: root)
        addJLWBees(on: root)
        addJLWDew(on: root)
        addJLWGrass(on: root)
        addJLWButterfly(on: root)
        addJLWStone(on: root)
        addJLWSoil(on: root)
        addJLWCloth(on: root)
        addJLWBase(on: root)
        addJLWShadow(on: root)
        polishSoftInkWellBarnMossCrestMaterials(on: root)
    }

    private static func addJLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkWellBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLWStems(on root: SCNNode) {
        if root.childNode(withName: "htJLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkWellBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkWellBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLWBees(on root: SCNNode) {
        if root.childNode(withName: "htJLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkWellBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLWDew(on root: SCNNode) {
        if root.childNode(withName: "htJLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkWellBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkWellBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkWellBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLWStone(on root: SCNNode) {
        if root.childNode(withName: "htJLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkWellBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkWellBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkWellBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLWBase(on root: SCNNode) {
        if root.childNode(withName: "htJLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkWellBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkWellBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkWellBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
