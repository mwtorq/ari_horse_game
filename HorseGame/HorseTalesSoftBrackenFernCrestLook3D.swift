import SceneKit
import UIKit

/// Soft HT SoftBrackenFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrackenFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBxaBlooms(on: root)
        addBxaStems(on: root)
        addBxaLeaves(on: root)
        addBxaBees(on: root)
        addBxaDew(on: root)
        addBxaGrass(on: root)
        addBxaButterfly(on: root)
        addBxaStone(on: root)
        addBxaSoil(on: root)
        addBxaCloth(on: root)
        addBxaBase(on: root)
        addBxaShadow(on: root)
        polishSoftBrackenFernCrestMaterials(on: root)
    }

    private static func addBxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrackenFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxaStems(on root: SCNNode) {
        if root.childNode(withName: "htBxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrackenFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrackenFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBxaBees(on root: SCNNode) {
        if root.childNode(withName: "htBxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrackenFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxaDew(on root: SCNNode) {
        if root.childNode(withName: "htBxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrackenFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htBxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrackenFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrackenFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxaStone(on root: SCNNode) {
        if root.childNode(withName: "htBxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrackenFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htBxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrackenFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htBxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrackenFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxaBase(on root: SCNNode) {
        if root.childNode(withName: "htBxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrackenFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htBxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrackenFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrackenFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
