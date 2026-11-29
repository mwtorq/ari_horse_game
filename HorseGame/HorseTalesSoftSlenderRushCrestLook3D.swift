import SceneKit
import UIKit

/// Soft HT SoftSlenderRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlenderRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFggBlooms(on: root)
        addFggStems(on: root)
        addFggLeaves(on: root)
        addFggBees(on: root)
        addFggDew(on: root)
        addFggGrass(on: root)
        addFggButterfly(on: root)
        addFggStone(on: root)
        addFggSoil(on: root)
        addFggCloth(on: root)
        addFggBase(on: root)
        addFggShadow(on: root)
        polishSoftSlenderRushCrestMaterials(on: root)
    }

    private static func addFggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlenderRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFggStems(on root: SCNNode) {
        if root.childNode(withName: "htFggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlenderRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlenderRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFggBees(on root: SCNNode) {
        if root.childNode(withName: "htFggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlenderRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFggDew(on root: SCNNode) {
        if root.childNode(withName: "htFggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlenderRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFggGrass(on root: SCNNode) {
        if root.childNode(withName: "htFggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlenderRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlenderRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFggStone(on root: SCNNode) {
        if root.childNode(withName: "htFggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlenderRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFggSoil(on root: SCNNode) {
        if root.childNode(withName: "htFggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFggCloth(on root: SCNNode) {
        if root.childNode(withName: "htFggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFggBase(on root: SCNNode) {
        if root.childNode(withName: "htFggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFggShadow(on root: SCNNode) {
        if root.childNode(withName: "htFggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFggShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlenderRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
