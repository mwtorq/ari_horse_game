import SceneKit
import UIKit

/// Soft HT SoftBonesetSpikeBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetSpikeBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBxbBlooms(on: root)
        addBxbStems(on: root)
        addBxbLeaves(on: root)
        addBxbBees(on: root)
        addBxbDew(on: root)
        addBxbGrass(on: root)
        addBxbButterfly(on: root)
        addBxbStone(on: root)
        addBxbSoil(on: root)
        addBxbCloth(on: root)
        addBxbBase(on: root)
        addBxbShadow(on: root)
        polishSoftBonesetSpikeBloomMaterials(on: root)
    }

    private static func addBxbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBxbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetSpikeBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxbStems(on root: SCNNode) {
        if root.childNode(withName: "htBxbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetSpikeBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBxbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBxbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetSpikeBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBxbBees(on root: SCNNode) {
        if root.childNode(withName: "htBxbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetSpikeBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxbDew(on root: SCNNode) {
        if root.childNode(withName: "htBxbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetSpikeBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBxbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBxbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetSpikeBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBxbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBxbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetSpikeBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBxbStone(on root: SCNNode) {
        if root.childNode(withName: "htBxbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetSpikeBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBxbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBxbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBxbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxbBase(on root: SCNNode) {
        if root.childNode(withName: "htBxbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBxbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBxbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBxbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetSpikeBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
