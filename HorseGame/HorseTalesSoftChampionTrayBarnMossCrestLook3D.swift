import SceneKit
import UIKit

/// Soft HT SoftChampionTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCHBlooms(on: root)
        addJCHStems(on: root)
        addJCHLeaves(on: root)
        addJCHBees(on: root)
        addJCHDew(on: root)
        addJCHGrass(on: root)
        addJCHButterfly(on: root)
        addJCHStone(on: root)
        addJCHSoil(on: root)
        addJCHCloth(on: root)
        addJCHBase(on: root)
        addJCHShadow(on: root)
        polishSoftChampionTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCHStems(on root: SCNNode) {
        if root.childNode(withName: "htJCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCHBees(on root: SCNNode) {
        if root.childNode(withName: "htJCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCHDew(on root: SCNNode) {
        if root.childNode(withName: "htJCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCHStone(on root: SCNNode) {
        if root.childNode(withName: "htJCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCHBase(on root: SCNNode) {
        if root.childNode(withName: "htJCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
