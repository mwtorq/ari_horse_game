import SceneKit
import UIKit

/// Soft HT SoftInstrumentTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInstrumentTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFTBlooms(on: root)
        addGFTStems(on: root)
        addGFTLeaves(on: root)
        addGFTBees(on: root)
        addGFTDew(on: root)
        addGFTGrass(on: root)
        addGFTButterfly(on: root)
        addGFTStone(on: root)
        addGFTSoil(on: root)
        addGFTCloth(on: root)
        addGFTBase(on: root)
        addGFTShadow(on: root)
        polishSoftInstrumentTrayMossCrestMaterials(on: root)
    }

    private static func addGFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInstrumentTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFTStems(on root: SCNNode) {
        if root.childNode(withName: "htGFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInstrumentTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInstrumentTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFTBees(on root: SCNNode) {
        if root.childNode(withName: "htGFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInstrumentTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFTDew(on root: SCNNode) {
        if root.childNode(withName: "htGFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInstrumentTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInstrumentTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInstrumentTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFTStone(on root: SCNNode) {
        if root.childNode(withName: "htGFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInstrumentTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInstrumentTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInstrumentTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFTBase(on root: SCNNode) {
        if root.childNode(withName: "htGFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInstrumentTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInstrumentTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInstrumentTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
