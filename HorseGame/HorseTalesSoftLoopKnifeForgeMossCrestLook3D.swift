import SceneKit
import UIKit

/// Soft HT SoftLoopKnifeForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoopKnifeForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZEBlooms(on: root)
        addEZEStems(on: root)
        addEZELeaves(on: root)
        addEZEBees(on: root)
        addEZEDew(on: root)
        addEZEGrass(on: root)
        addEZEButterfly(on: root)
        addEZEStone(on: root)
        addEZESoil(on: root)
        addEZECloth(on: root)
        addEZEBase(on: root)
        addEZEShadow(on: root)
        polishSoftLoopKnifeForgeMossCrestMaterials(on: root)
    }

    private static func addEZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoopKnifeForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZEStems(on root: SCNNode) {
        if root.childNode(withName: "htEZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoopKnifeForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoopKnifeForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZEBees(on root: SCNNode) {
        if root.childNode(withName: "htEZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoopKnifeForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZEDew(on root: SCNNode) {
        if root.childNode(withName: "htEZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoopKnifeForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoopKnifeForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoopKnifeForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZEStone(on root: SCNNode) {
        if root.childNode(withName: "htEZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoopKnifeForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZESoil(on root: SCNNode) {
        if root.childNode(withName: "htEZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoopKnifeForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZECloth(on root: SCNNode) {
        if root.childNode(withName: "htEZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoopKnifeForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZEBase(on root: SCNNode) {
        if root.childNode(withName: "htEZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoopKnifeForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoopKnifeForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoopKnifeForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
