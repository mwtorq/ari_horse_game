import SceneKit
import UIKit

/// Soft HT SoftVetKitForcepsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitForcepsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLQBlooms(on: root)
        addHLQStems(on: root)
        addHLQLeaves(on: root)
        addHLQBees(on: root)
        addHLQDew(on: root)
        addHLQGrass(on: root)
        addHLQButterfly(on: root)
        addHLQStone(on: root)
        addHLQSoil(on: root)
        addHLQCloth(on: root)
        addHLQBase(on: root)
        addHLQShadow(on: root)
        polishSoftVetKitForcepsMossCrestMaterials(on: root)
    }

    private static func addHLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitForcepsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLQStems(on root: SCNNode) {
        if root.childNode(withName: "htHLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitForcepsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitForcepsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLQBees(on root: SCNNode) {
        if root.childNode(withName: "htHLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitForcepsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLQDew(on root: SCNNode) {
        if root.childNode(withName: "htHLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitForcepsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitForcepsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitForcepsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLQStone(on root: SCNNode) {
        if root.childNode(withName: "htHLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitForcepsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitForcepsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitForcepsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLQBase(on root: SCNNode) {
        if root.childNode(withName: "htHLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitForcepsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitForcepsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitForcepsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
