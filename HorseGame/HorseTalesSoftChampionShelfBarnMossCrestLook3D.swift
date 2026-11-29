import SceneKit
import UIKit

/// Soft HT SoftChampionShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBRBlooms(on: root)
        addJBRStems(on: root)
        addJBRLeaves(on: root)
        addJBRBees(on: root)
        addJBRDew(on: root)
        addJBRGrass(on: root)
        addJBRButterfly(on: root)
        addJBRStone(on: root)
        addJBRSoil(on: root)
        addJBRCloth(on: root)
        addJBRBase(on: root)
        addJBRShadow(on: root)
        polishSoftChampionShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBRStems(on root: SCNNode) {
        if root.childNode(withName: "htJBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBRBees(on root: SCNNode) {
        if root.childNode(withName: "htJBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBRDew(on root: SCNNode) {
        if root.childNode(withName: "htJBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBRStone(on root: SCNNode) {
        if root.childNode(withName: "htJBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBRBase(on root: SCNNode) {
        if root.childNode(withName: "htJBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
