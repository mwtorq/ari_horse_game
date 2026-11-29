import SceneKit
import UIKit

/// Soft HT SoftCornoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWyyBlooms(on: root)
        addWyyStems(on: root)
        addWyyLeaves(on: root)
        addWyyBees(on: root)
        addWyyDew(on: root)
        addWyyGrass(on: root)
        addWyyButterfly(on: root)
        addWyyStone(on: root)
        addWyySoil(on: root)
        addWyyCloth(on: root)
        addWyyBase(on: root)
        addWyyShadow(on: root)
        polishSoftCornoBloomCrestMaterials(on: root)
    }

    private static func addWyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyyStems(on root: SCNNode) {
        if root.childNode(withName: "htWyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWyyBees(on root: SCNNode) {
        if root.childNode(withName: "htWyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyyDew(on root: SCNNode) {
        if root.childNode(withName: "htWyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htWyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyyStone(on root: SCNNode) {
        if root.childNode(withName: "htWyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyySoil(on root: SCNNode) {
        if root.childNode(withName: "htWyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htWyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyyBase(on root: SCNNode) {
        if root.childNode(withName: "htWyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htWyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
