import SceneKit
import UIKit

/// Soft HT SoftThreadBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYTBlooms(on: root)
        addJYTStems(on: root)
        addJYTLeaves(on: root)
        addJYTBees(on: root)
        addJYTDew(on: root)
        addJYTGrass(on: root)
        addJYTButterfly(on: root)
        addJYTStone(on: root)
        addJYTSoil(on: root)
        addJYTCloth(on: root)
        addJYTBase(on: root)
        addJYTShadow(on: root)
        polishSoftThreadBagBarnMossCrestMaterials(on: root)
    }

    private static func addJYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYTStems(on root: SCNNode) {
        if root.childNode(withName: "htJYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYTBees(on root: SCNNode) {
        if root.childNode(withName: "htJYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYTDew(on root: SCNNode) {
        if root.childNode(withName: "htJYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYTStone(on root: SCNNode) {
        if root.childNode(withName: "htJYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYTBase(on root: SCNNode) {
        if root.childNode(withName: "htJYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
