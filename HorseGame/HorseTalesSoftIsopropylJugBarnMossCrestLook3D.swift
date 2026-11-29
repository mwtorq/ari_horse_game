import SceneKit
import UIKit

/// Soft HT SoftIsopropylJugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIsopropylJugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFZBlooms(on: root)
        addGFZStems(on: root)
        addGFZLeaves(on: root)
        addGFZBees(on: root)
        addGFZDew(on: root)
        addGFZGrass(on: root)
        addGFZButterfly(on: root)
        addGFZStone(on: root)
        addGFZSoil(on: root)
        addGFZCloth(on: root)
        addGFZBase(on: root)
        addGFZShadow(on: root)
        polishSoftIsopropylJugBarnMossCrestMaterials(on: root)
    }

    private static func addGFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softIsopropylJugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFZStems(on root: SCNNode) {
        if root.childNode(withName: "htGFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softIsopropylJugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softIsopropylJugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFZBees(on root: SCNNode) {
        if root.childNode(withName: "htGFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softIsopropylJugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFZDew(on root: SCNNode) {
        if root.childNode(withName: "htGFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softIsopropylJugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softIsopropylJugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softIsopropylJugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFZStone(on root: SCNNode) {
        if root.childNode(withName: "htGFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softIsopropylJugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsopropylJugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsopropylJugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFZBase(on root: SCNNode) {
        if root.childNode(withName: "htGFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsopropylJugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsopropylJugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIsopropylJugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
