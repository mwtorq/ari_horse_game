import SceneKit
import UIKit

/// Soft HT SoftGoldenrodSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addGspBlooms(on: root)
        addGspStems(on: root)
        addGspLeaves(on: root)
        addGspBees(on: root)
        addGspDew(on: root)
        addGspGrass(on: root)
        addGspButterfly(on: root)
        addGspStone(on: root)
        addGspSoil(on: root)
        addGspCloth(on: root)
        addGspBase(on: root)
        addGspShadow(on: root)
        polishSoftGoldenrodSpikeMaterials(on: root)
    }

    private static func addGspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodSpikeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGspStems(on root: SCNNode) {
        if root.childNode(withName: "htGspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodSpikeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGspBees(on root: SCNNode) {
        if root.childNode(withName: "htGspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodSpikeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGspDew(on root: SCNNode) {
        if root.childNode(withName: "htGspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodSpikeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGspGrass(on root: SCNNode) {
        if root.childNode(withName: "htGspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodSpikeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGspStone(on root: SCNNode) {
        if root.childNode(withName: "htGspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodSpikeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGspSoil(on root: SCNNode) {
        if root.childNode(withName: "htGspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodSpikeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGspCloth(on root: SCNNode) {
        if root.childNode(withName: "htGspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodSpikeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGspBase(on root: SCNNode) {
        if root.childNode(withName: "htGspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodSpikeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGspShadow(on root: SCNNode) {
        if root.childNode(withName: "htGspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGspShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodSpikeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
