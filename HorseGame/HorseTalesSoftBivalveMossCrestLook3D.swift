import SceneKit
import UIKit

/// Soft HT SoftBivalveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBivalveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLeiBlooms(on: root)
        addLeiStems(on: root)
        addLeiLeaves(on: root)
        addLeiBees(on: root)
        addLeiDew(on: root)
        addLeiGrass(on: root)
        addLeiButterfly(on: root)
        addLeiStone(on: root)
        addLeiSoil(on: root)
        addLeiCloth(on: root)
        addLeiBase(on: root)
        addLeiShadow(on: root)
        polishSoftBivalveMossCrestMaterials(on: root)
    }

    private static func addLeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBivalveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeiStems(on root: SCNNode) {
        if root.childNode(withName: "htLeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBivalveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBivalveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLeiBees(on root: SCNNode) {
        if root.childNode(withName: "htLeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBivalveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeiDew(on root: SCNNode) {
        if root.childNode(withName: "htLeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBivalveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBivalveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBivalveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeiStone(on root: SCNNode) {
        if root.childNode(withName: "htLeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBivalveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBivalveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBivalveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeiBase(on root: SCNNode) {
        if root.childNode(withName: "htLeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBivalveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBivalveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBivalveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
