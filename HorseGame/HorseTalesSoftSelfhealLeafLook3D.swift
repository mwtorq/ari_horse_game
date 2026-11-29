import SceneKit
import UIKit

/// Soft HT SoftSelfhealLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSelfhealLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSfeBlooms(on: root)
        addSfeStems(on: root)
        addSfeLeaves(on: root)
        addSfeBees(on: root)
        addSfeDew(on: root)
        addSfeGrass(on: root)
        addSfeButterfly(on: root)
        addSfeStone(on: root)
        addSfeSoil(on: root)
        addSfeCloth(on: root)
        addSfeBase(on: root)
        addSfeShadow(on: root)
        polishSoftSelfhealLeafMaterials(on: root)
    }

    private static func addSfeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSelfhealLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfeStems(on root: SCNNode) {
        if root.childNode(withName: "htSfeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSelfhealLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSelfhealLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfeBees(on root: SCNNode) {
        if root.childNode(withName: "htSfeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSelfhealLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfeDew(on root: SCNNode) {
        if root.childNode(withName: "htSfeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSelfhealLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSelfhealLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSelfhealLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfeStone(on root: SCNNode) {
        if root.childNode(withName: "htSfeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSelfhealLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfeBase(on root: SCNNode) {
        if root.childNode(withName: "htSfeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSelfhealLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
