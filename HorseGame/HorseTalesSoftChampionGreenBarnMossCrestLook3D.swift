import SceneKit
import UIKit

/// Soft HT SoftChampionGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBHBlooms(on: root)
        addJBHStems(on: root)
        addJBHLeaves(on: root)
        addJBHBees(on: root)
        addJBHDew(on: root)
        addJBHGrass(on: root)
        addJBHButterfly(on: root)
        addJBHStone(on: root)
        addJBHSoil(on: root)
        addJBHCloth(on: root)
        addJBHBase(on: root)
        addJBHShadow(on: root)
        polishSoftChampionGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBHStems(on root: SCNNode) {
        if root.childNode(withName: "htJBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBHBees(on root: SCNNode) {
        if root.childNode(withName: "htJBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBHDew(on root: SCNNode) {
        if root.childNode(withName: "htJBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBHStone(on root: SCNNode) {
        if root.childNode(withName: "htJBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBHBase(on root: SCNNode) {
        if root.childNode(withName: "htJBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
