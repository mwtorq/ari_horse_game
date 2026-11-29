import SceneKit
import UIKit

/// Soft HT SoftChampionSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBDBlooms(on: root)
        addJBDStems(on: root)
        addJBDLeaves(on: root)
        addJBDBees(on: root)
        addJBDDew(on: root)
        addJBDGrass(on: root)
        addJBDButterfly(on: root)
        addJBDStone(on: root)
        addJBDSoil(on: root)
        addJBDCloth(on: root)
        addJBDBase(on: root)
        addJBDShadow(on: root)
        polishSoftChampionSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBDStems(on root: SCNNode) {
        if root.childNode(withName: "htJBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBDBees(on root: SCNNode) {
        if root.childNode(withName: "htJBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBDDew(on root: SCNNode) {
        if root.childNode(withName: "htJBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBDStone(on root: SCNNode) {
        if root.childNode(withName: "htJBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBDBase(on root: SCNNode) {
        if root.childNode(withName: "htJBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
