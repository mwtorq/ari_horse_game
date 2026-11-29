import SceneKit
import UIKit

/// Soft HT SoftSeparatorAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeparatorAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELTBlooms(on: root)
        addELTStems(on: root)
        addELTLeaves(on: root)
        addELTBees(on: root)
        addELTDew(on: root)
        addELTGrass(on: root)
        addELTButterfly(on: root)
        addELTStone(on: root)
        addELTSoil(on: root)
        addELTCloth(on: root)
        addELTBase(on: root)
        addELTShadow(on: root)
        polishSoftSeparatorAirMossCrestMaterials(on: root)
    }

    private static func addELTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeparatorAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELTStems(on root: SCNNode) {
        if root.childNode(withName: "htELTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeparatorAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeparatorAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELTBees(on root: SCNNode) {
        if root.childNode(withName: "htELTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeparatorAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELTDew(on root: SCNNode) {
        if root.childNode(withName: "htELTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeparatorAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELTGrass(on root: SCNNode) {
        if root.childNode(withName: "htELTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeparatorAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeparatorAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELTStone(on root: SCNNode) {
        if root.childNode(withName: "htELTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeparatorAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELTSoil(on root: SCNNode) {
        if root.childNode(withName: "htELTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeparatorAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELTCloth(on root: SCNNode) {
        if root.childNode(withName: "htELTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeparatorAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELTBase(on root: SCNNode) {
        if root.childNode(withName: "htELTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeparatorAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELTShadow(on root: SCNNode) {
        if root.childNode(withName: "htELTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeparatorAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeparatorAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
