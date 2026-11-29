import SceneKit
import UIKit

/// Soft HT SoftChampionCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBYBlooms(on: root)
        addJBYStems(on: root)
        addJBYLeaves(on: root)
        addJBYBees(on: root)
        addJBYDew(on: root)
        addJBYGrass(on: root)
        addJBYButterfly(on: root)
        addJBYStone(on: root)
        addJBYSoil(on: root)
        addJBYCloth(on: root)
        addJBYBase(on: root)
        addJBYShadow(on: root)
        polishSoftChampionCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBYStems(on root: SCNNode) {
        if root.childNode(withName: "htJBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBYBees(on root: SCNNode) {
        if root.childNode(withName: "htJBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBYDew(on root: SCNNode) {
        if root.childNode(withName: "htJBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBYStone(on root: SCNNode) {
        if root.childNode(withName: "htJBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBYBase(on root: SCNNode) {
        if root.childNode(withName: "htJBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
