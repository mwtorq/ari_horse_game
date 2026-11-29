import SceneKit
import UIKit

/// Soft HT SoftLavenderHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLavenderHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDQBlooms(on: root)
        addFDQStems(on: root)
        addFDQLeaves(on: root)
        addFDQBees(on: root)
        addFDQDew(on: root)
        addFDQGrass(on: root)
        addFDQButterfly(on: root)
        addFDQStone(on: root)
        addFDQSoil(on: root)
        addFDQCloth(on: root)
        addFDQBase(on: root)
        addFDQShadow(on: root)
        polishSoftLavenderHoofMossCrestMaterials(on: root)
    }

    private static func addFDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLavenderHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDQStems(on root: SCNNode) {
        if root.childNode(withName: "htFDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLavenderHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLavenderHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDQBees(on root: SCNNode) {
        if root.childNode(withName: "htFDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLavenderHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDQDew(on root: SCNNode) {
        if root.childNode(withName: "htFDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLavenderHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLavenderHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLavenderHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDQStone(on root: SCNNode) {
        if root.childNode(withName: "htFDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLavenderHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLavenderHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLavenderHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDQBase(on root: SCNNode) {
        if root.childNode(withName: "htFDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLavenderHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLavenderHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLavenderHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
