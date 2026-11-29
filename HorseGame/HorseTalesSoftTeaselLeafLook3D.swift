import SceneKit
import UIKit

/// Soft HT SoftTeaselLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaselLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addTefBlooms(on: root)
        addTefStems(on: root)
        addTefLeaves(on: root)
        addTefBees(on: root)
        addTefDew(on: root)
        addTefGrass(on: root)
        addTefButterfly(on: root)
        addTefStone(on: root)
        addTefSoil(on: root)
        addTefCloth(on: root)
        addTefBase(on: root)
        addTefShadow(on: root)
        polishSoftTeaselLeafMaterials(on: root)
    }

    private static func addTefBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTefBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaselLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTefStems(on root: SCNNode) {
        if root.childNode(withName: "htTefStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaselLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTefLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTefLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaselLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTefBees(on root: SCNNode) {
        if root.childNode(withName: "htTefBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaselLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTefDew(on root: SCNNode) {
        if root.childNode(withName: "htTefDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaselLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTefGrass(on root: SCNNode) {
        if root.childNode(withName: "htTefGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaselLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTefButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTefButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaselLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTefStone(on root: SCNNode) {
        if root.childNode(withName: "htTefStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaselLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTefSoil(on root: SCNNode) {
        if root.childNode(withName: "htTefSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTefCloth(on root: SCNNode) {
        if root.childNode(withName: "htTefCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTefBase(on root: SCNNode) {
        if root.childNode(withName: "htTefBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTefShadow(on root: SCNNode) {
        if root.childNode(withName: "htTefShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTefShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaselLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
