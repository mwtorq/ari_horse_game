import SceneKit
import UIKit

/// Soft HT SoftSealSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJTBlooms(on: root)
        addJJTStems(on: root)
        addJJTLeaves(on: root)
        addJJTBees(on: root)
        addJJTDew(on: root)
        addJJTGrass(on: root)
        addJJTButterfly(on: root)
        addJJTStone(on: root)
        addJJTSoil(on: root)
        addJJTCloth(on: root)
        addJJTBase(on: root)
        addJJTShadow(on: root)
        polishSoftSealSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJTStems(on root: SCNNode) {
        if root.childNode(withName: "htJJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJTBees(on root: SCNNode) {
        if root.childNode(withName: "htJJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJTDew(on root: SCNNode) {
        if root.childNode(withName: "htJJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJTStone(on root: SCNNode) {
        if root.childNode(withName: "htJJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJTBase(on root: SCNNode) {
        if root.childNode(withName: "htJJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
