import SceneKit
import UIKit

/// Soft HT SoftSquashBlossom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquashBlossomLook3D {

    static func applyAll(on root: SCNNode) {
        addSsqBlooms(on: root)
        addSsqStems(on: root)
        addSsqLeaves(on: root)
        addSsqBees(on: root)
        addSsqDew(on: root)
        addSsqGrass(on: root)
        addSsqButterfly(on: root)
        addSsqStone(on: root)
        addSsqSoil(on: root)
        addSsqCloth(on: root)
        addSsqBase(on: root)
        addSsqShadow(on: root)
        polishSoftSquashBlossomMaterials(on: root)
    }

    private static func addSsqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquashBlossomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsqStems(on root: SCNNode) {
        if root.childNode(withName: "htSsqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquashBlossomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquashBlossomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsqBees(on root: SCNNode) {
        if root.childNode(withName: "htSsqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquashBlossomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsqDew(on root: SCNNode) {
        if root.childNode(withName: "htSsqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquashBlossomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquashBlossomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquashBlossomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsqStone(on root: SCNNode) {
        if root.childNode(withName: "htSsqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquashBlossomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquashBlossomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquashBlossomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsqBase(on root: SCNNode) {
        if root.childNode(withName: "htSsqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquashBlossomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquashBlossomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquashBlossomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
