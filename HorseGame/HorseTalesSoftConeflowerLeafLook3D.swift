import SceneKit
import UIKit

/// Soft HT SoftConeflowerLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCfeBlooms(on: root)
        addCfeStems(on: root)
        addCfeLeaves(on: root)
        addCfeBees(on: root)
        addCfeDew(on: root)
        addCfeGrass(on: root)
        addCfeButterfly(on: root)
        addCfeStone(on: root)
        addCfeSoil(on: root)
        addCfeCloth(on: root)
        addCfeBase(on: root)
        addCfeShadow(on: root)
        polishSoftConeflowerLeafMaterials(on: root)
    }

    private static func addCfeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfeStems(on root: SCNNode) {
        if root.childNode(withName: "htCfeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfeBees(on root: SCNNode) {
        if root.childNode(withName: "htCfeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfeDew(on root: SCNNode) {
        if root.childNode(withName: "htCfeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfeGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfeStone(on root: SCNNode) {
        if root.childNode(withName: "htCfeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfeSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfeCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfeBase(on root: SCNNode) {
        if root.childNode(withName: "htCfeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfeShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
