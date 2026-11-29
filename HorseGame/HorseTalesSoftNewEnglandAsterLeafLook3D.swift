import SceneKit
import UIKit

/// Soft HT SoftNewEnglandAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewEnglandAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addNefBlooms(on: root)
        addNefStems(on: root)
        addNefLeaves(on: root)
        addNefBees(on: root)
        addNefDew(on: root)
        addNefGrass(on: root)
        addNefButterfly(on: root)
        addNefStone(on: root)
        addNefSoil(on: root)
        addNefCloth(on: root)
        addNefBase(on: root)
        addNefShadow(on: root)
        polishSoftNewEnglandAsterLeafMaterials(on: root)
    }

    private static func addNefBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNefBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewEnglandAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNefStems(on root: SCNNode) {
        if root.childNode(withName: "htNefStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewEnglandAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNefLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNefLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewEnglandAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNefBees(on root: SCNNode) {
        if root.childNode(withName: "htNefBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewEnglandAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNefDew(on root: SCNNode) {
        if root.childNode(withName: "htNefDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewEnglandAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNefGrass(on root: SCNNode) {
        if root.childNode(withName: "htNefGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewEnglandAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNefButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNefButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewEnglandAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNefStone(on root: SCNNode) {
        if root.childNode(withName: "htNefStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewEnglandAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNefSoil(on root: SCNNode) {
        if root.childNode(withName: "htNefSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNefCloth(on root: SCNNode) {
        if root.childNode(withName: "htNefCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNefBase(on root: SCNNode) {
        if root.childNode(withName: "htNefBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNefShadow(on root: SCNNode) {
        if root.childNode(withName: "htNefShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNefShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewEnglandAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
