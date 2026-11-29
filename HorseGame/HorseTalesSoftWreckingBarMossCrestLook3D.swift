import SceneKit
import UIKit

/// Soft HT SoftWreckingBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreckingBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAZBlooms(on: root)
        addDAZStems(on: root)
        addDAZLeaves(on: root)
        addDAZBees(on: root)
        addDAZDew(on: root)
        addDAZGrass(on: root)
        addDAZButterfly(on: root)
        addDAZStone(on: root)
        addDAZSoil(on: root)
        addDAZCloth(on: root)
        addDAZBase(on: root)
        addDAZShadow(on: root)
        polishSoftWreckingBarMossCrestMaterials(on: root)
    }

    private static func addDAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreckingBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAZStems(on root: SCNNode) {
        if root.childNode(withName: "htDAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreckingBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreckingBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAZBees(on root: SCNNode) {
        if root.childNode(withName: "htDAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreckingBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAZDew(on root: SCNNode) {
        if root.childNode(withName: "htDAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreckingBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreckingBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreckingBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAZStone(on root: SCNNode) {
        if root.childNode(withName: "htDAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreckingBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreckingBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreckingBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAZBase(on root: SCNNode) {
        if root.childNode(withName: "htDAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreckingBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreckingBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreckingBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
