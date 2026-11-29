import SceneKit
import UIKit

/// Soft HT SoftChampionSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBTBlooms(on: root)
        addJBTStems(on: root)
        addJBTLeaves(on: root)
        addJBTBees(on: root)
        addJBTDew(on: root)
        addJBTGrass(on: root)
        addJBTButterfly(on: root)
        addJBTStone(on: root)
        addJBTSoil(on: root)
        addJBTCloth(on: root)
        addJBTBase(on: root)
        addJBTShadow(on: root)
        polishSoftChampionSignBarnMossCrestMaterials(on: root)
    }

    private static func addJBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBTStems(on root: SCNNode) {
        if root.childNode(withName: "htJBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBTBees(on root: SCNNode) {
        if root.childNode(withName: "htJBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBTDew(on root: SCNNode) {
        if root.childNode(withName: "htJBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBTStone(on root: SCNNode) {
        if root.childNode(withName: "htJBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBTBase(on root: SCNNode) {
        if root.childNode(withName: "htJBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
