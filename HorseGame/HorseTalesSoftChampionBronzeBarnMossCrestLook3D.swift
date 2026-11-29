import SceneKit
import UIKit

/// Soft HT SoftChampionBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBEBlooms(on: root)
        addJBEStems(on: root)
        addJBELeaves(on: root)
        addJBEBees(on: root)
        addJBEDew(on: root)
        addJBEGrass(on: root)
        addJBEButterfly(on: root)
        addJBEStone(on: root)
        addJBESoil(on: root)
        addJBECloth(on: root)
        addJBEBase(on: root)
        addJBEShadow(on: root)
        polishSoftChampionBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBEStems(on root: SCNNode) {
        if root.childNode(withName: "htJBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBEBees(on root: SCNNode) {
        if root.childNode(withName: "htJBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBEDew(on root: SCNNode) {
        if root.childNode(withName: "htJBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBEStone(on root: SCNNode) {
        if root.childNode(withName: "htJBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBESoil(on root: SCNNode) {
        if root.childNode(withName: "htJBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBECloth(on root: SCNNode) {
        if root.childNode(withName: "htJBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBEBase(on root: SCNNode) {
        if root.childNode(withName: "htJBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
