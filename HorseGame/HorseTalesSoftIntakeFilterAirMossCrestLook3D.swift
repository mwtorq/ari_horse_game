import SceneKit
import UIKit

/// Soft HT SoftIntakeFilterAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIntakeFilterAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMLBlooms(on: root)
        addEMLStems(on: root)
        addEMLLeaves(on: root)
        addEMLBees(on: root)
        addEMLDew(on: root)
        addEMLGrass(on: root)
        addEMLButterfly(on: root)
        addEMLStone(on: root)
        addEMLSoil(on: root)
        addEMLCloth(on: root)
        addEMLBase(on: root)
        addEMLShadow(on: root)
        polishSoftIntakeFilterAirMossCrestMaterials(on: root)
    }

    private static func addEMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softIntakeFilterAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMLStems(on root: SCNNode) {
        if root.childNode(withName: "htEMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softIntakeFilterAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softIntakeFilterAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMLBees(on root: SCNNode) {
        if root.childNode(withName: "htEMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softIntakeFilterAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMLDew(on root: SCNNode) {
        if root.childNode(withName: "htEMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softIntakeFilterAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softIntakeFilterAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softIntakeFilterAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMLStone(on root: SCNNode) {
        if root.childNode(withName: "htEMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softIntakeFilterAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIntakeFilterAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIntakeFilterAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMLBase(on root: SCNNode) {
        if root.childNode(withName: "htEMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIntakeFilterAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIntakeFilterAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIntakeFilterAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
