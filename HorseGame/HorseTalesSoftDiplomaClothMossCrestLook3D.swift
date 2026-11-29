import SceneKit
import UIKit

/// Soft HT SoftDiplomaClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNTBlooms(on: root)
        addJNTStems(on: root)
        addJNTLeaves(on: root)
        addJNTBees(on: root)
        addJNTDew(on: root)
        addJNTGrass(on: root)
        addJNTButterfly(on: root)
        addJNTStone(on: root)
        addJNTSoil(on: root)
        addJNTCloth(on: root)
        addJNTBase(on: root)
        addJNTShadow(on: root)
        polishSoftDiplomaClothMossCrestMaterials(on: root)
    }

    private static func addJNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNTStems(on root: SCNNode) {
        if root.childNode(withName: "htJNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNTBees(on root: SCNNode) {
        if root.childNode(withName: "htJNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNTDew(on root: SCNNode) {
        if root.childNode(withName: "htJNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNTStone(on root: SCNNode) {
        if root.childNode(withName: "htJNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNTBase(on root: SCNNode) {
        if root.childNode(withName: "htJNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
