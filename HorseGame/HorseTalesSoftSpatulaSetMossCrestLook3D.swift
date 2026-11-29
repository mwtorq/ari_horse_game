import SceneKit
import UIKit

/// Soft HT SoftSpatulaSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpatulaSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVLBlooms(on: root)
        addDVLStems(on: root)
        addDVLLeaves(on: root)
        addDVLBees(on: root)
        addDVLDew(on: root)
        addDVLGrass(on: root)
        addDVLButterfly(on: root)
        addDVLStone(on: root)
        addDVLSoil(on: root)
        addDVLCloth(on: root)
        addDVLBase(on: root)
        addDVLShadow(on: root)
        polishSoftSpatulaSetMossCrestMaterials(on: root)
    }

    private static func addDVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpatulaSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVLStems(on root: SCNNode) {
        if root.childNode(withName: "htDVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpatulaSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpatulaSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVLBees(on root: SCNNode) {
        if root.childNode(withName: "htDVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpatulaSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVLDew(on root: SCNNode) {
        if root.childNode(withName: "htDVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpatulaSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpatulaSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpatulaSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVLStone(on root: SCNNode) {
        if root.childNode(withName: "htDVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpatulaSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatulaSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatulaSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVLBase(on root: SCNNode) {
        if root.childNode(withName: "htDVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatulaSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatulaSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpatulaSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
