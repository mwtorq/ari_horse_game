import SceneKit
import UIKit

/// Soft HT SoftBonesetSpikeLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetSpikeLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBsfBlooms(on: root)
        addBsfStems(on: root)
        addBsfLeaves(on: root)
        addBsfBees(on: root)
        addBsfDew(on: root)
        addBsfGrass(on: root)
        addBsfButterfly(on: root)
        addBsfStone(on: root)
        addBsfSoil(on: root)
        addBsfCloth(on: root)
        addBsfBase(on: root)
        addBsfShadow(on: root)
        polishSoftBonesetSpikeLeafMaterials(on: root)
    }

    private static func addBsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetSpikeLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsfStems(on root: SCNNode) {
        if root.childNode(withName: "htBsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetSpikeLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetSpikeLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsfBees(on root: SCNNode) {
        if root.childNode(withName: "htBsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetSpikeLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsfDew(on root: SCNNode) {
        if root.childNode(withName: "htBsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetSpikeLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetSpikeLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetSpikeLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsfStone(on root: SCNNode) {
        if root.childNode(withName: "htBsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetSpikeLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsfBase(on root: SCNNode) {
        if root.childNode(withName: "htBsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetSpikeLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetSpikeLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
