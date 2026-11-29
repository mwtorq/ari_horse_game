import SceneKit
import UIKit

/// Soft HT SoftArenaLetterEMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterEMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMTBlooms(on: root)
        addFMTStems(on: root)
        addFMTLeaves(on: root)
        addFMTBees(on: root)
        addFMTDew(on: root)
        addFMTGrass(on: root)
        addFMTButterfly(on: root)
        addFMTStone(on: root)
        addFMTSoil(on: root)
        addFMTCloth(on: root)
        addFMTBase(on: root)
        addFMTShadow(on: root)
        polishSoftArenaLetterEMossCrestMaterials(on: root)
    }

    private static func addFMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterEMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMTStems(on root: SCNNode) {
        if root.childNode(withName: "htFMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterEMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterEMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMTBees(on root: SCNNode) {
        if root.childNode(withName: "htFMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterEMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMTDew(on root: SCNNode) {
        if root.childNode(withName: "htFMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterEMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterEMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterEMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMTStone(on root: SCNNode) {
        if root.childNode(withName: "htFMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterEMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterEMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterEMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMTBase(on root: SCNNode) {
        if root.childNode(withName: "htFMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterEMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterEMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterEMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
