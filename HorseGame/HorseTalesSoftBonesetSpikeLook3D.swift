import SceneKit
import UIKit

/// Soft HT SoftBonesetSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addBspBlooms(on: root)
        addBspStems(on: root)
        addBspLeaves(on: root)
        addBspBees(on: root)
        addBspDew(on: root)
        addBspGrass(on: root)
        addBspButterfly(on: root)
        addBspStone(on: root)
        addBspSoil(on: root)
        addBspCloth(on: root)
        addBspBase(on: root)
        addBspShadow(on: root)
        polishSoftBonesetSpikeMaterials(on: root)
    }

    private static func addBspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetSpikeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBspStems(on root: SCNNode) {
        if root.childNode(withName: "htBspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetSpikeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBspBees(on root: SCNNode) {
        if root.childNode(withName: "htBspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetSpikeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBspDew(on root: SCNNode) {
        if root.childNode(withName: "htBspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetSpikeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBspGrass(on root: SCNNode) {
        if root.childNode(withName: "htBspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetSpikeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBspStone(on root: SCNNode) {
        if root.childNode(withName: "htBspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetSpikeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBspSoil(on root: SCNNode) {
        if root.childNode(withName: "htBspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetSpikeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBspCloth(on root: SCNNode) {
        if root.childNode(withName: "htBspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetSpikeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBspBase(on root: SCNNode) {
        if root.childNode(withName: "htBspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetSpikeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBspShadow(on root: SCNNode) {
        if root.childNode(withName: "htBspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBspShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetSpikeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
