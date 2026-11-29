import SceneKit
import UIKit

/// Soft HT SoftSealFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKTBlooms(on: root)
        addJKTStems(on: root)
        addJKTLeaves(on: root)
        addJKTBees(on: root)
        addJKTDew(on: root)
        addJKTGrass(on: root)
        addJKTButterfly(on: root)
        addJKTStone(on: root)
        addJKTSoil(on: root)
        addJKTCloth(on: root)
        addJKTBase(on: root)
        addJKTShadow(on: root)
        polishSoftSealFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKTStems(on root: SCNNode) {
        if root.childNode(withName: "htJKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKTBees(on root: SCNNode) {
        if root.childNode(withName: "htJKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKTDew(on root: SCNNode) {
        if root.childNode(withName: "htJKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKTStone(on root: SCNNode) {
        if root.childNode(withName: "htJKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKTBase(on root: SCNNode) {
        if root.childNode(withName: "htJKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
