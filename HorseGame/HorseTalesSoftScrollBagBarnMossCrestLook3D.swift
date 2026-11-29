import SceneKit
import UIKit

/// Soft HT SoftScrollBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJITBlooms(on: root)
        addJITStems(on: root)
        addJITLeaves(on: root)
        addJITBees(on: root)
        addJITDew(on: root)
        addJITGrass(on: root)
        addJITButterfly(on: root)
        addJITStone(on: root)
        addJITSoil(on: root)
        addJITCloth(on: root)
        addJITBase(on: root)
        addJITShadow(on: root)
        polishSoftScrollBagBarnMossCrestMaterials(on: root)
    }

    private static func addJITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJITStems(on root: SCNNode) {
        if root.childNode(withName: "htJITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJITBees(on root: SCNNode) {
        if root.childNode(withName: "htJITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJITDew(on root: SCNNode) {
        if root.childNode(withName: "htJITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJITGrass(on root: SCNNode) {
        if root.childNode(withName: "htJITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJITStone(on root: SCNNode) {
        if root.childNode(withName: "htJITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJITSoil(on root: SCNNode) {
        if root.childNode(withName: "htJITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJITCloth(on root: SCNNode) {
        if root.childNode(withName: "htJITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJITBase(on root: SCNNode) {
        if root.childNode(withName: "htJITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJITShadow(on root: SCNNode) {
        if root.childNode(withName: "htJITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJITShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
