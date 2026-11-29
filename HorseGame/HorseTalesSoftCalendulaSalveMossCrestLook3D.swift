import SceneKit
import UIKit

/// Soft HT SoftCalendulaSalveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaSalveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDTBlooms(on: root)
        addFDTStems(on: root)
        addFDTLeaves(on: root)
        addFDTBees(on: root)
        addFDTDew(on: root)
        addFDTGrass(on: root)
        addFDTButterfly(on: root)
        addFDTStone(on: root)
        addFDTSoil(on: root)
        addFDTCloth(on: root)
        addFDTBase(on: root)
        addFDTShadow(on: root)
        polishSoftCalendulaSalveMossCrestMaterials(on: root)
    }

    private static func addFDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaSalveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDTStems(on root: SCNNode) {
        if root.childNode(withName: "htFDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaSalveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaSalveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDTBees(on root: SCNNode) {
        if root.childNode(withName: "htFDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaSalveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDTDew(on root: SCNNode) {
        if root.childNode(withName: "htFDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaSalveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaSalveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaSalveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDTStone(on root: SCNNode) {
        if root.childNode(withName: "htFDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaSalveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaSalveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaSalveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDTBase(on root: SCNNode) {
        if root.childNode(withName: "htFDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaSalveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaSalveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaSalveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
