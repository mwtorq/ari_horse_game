import SceneKit
import UIKit

/// Soft HT SoftIronweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addIwlBlooms(on: root)
        addIwlStems(on: root)
        addIwlLeaves(on: root)
        addIwlBees(on: root)
        addIwlDew(on: root)
        addIwlGrass(on: root)
        addIwlButterfly(on: root)
        addIwlStone(on: root)
        addIwlSoil(on: root)
        addIwlCloth(on: root)
        addIwlBase(on: root)
        addIwlShadow(on: root)
        polishSoftIronweedLeafMaterials(on: root)
    }

    private static func addIwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwlStems(on root: SCNNode) {
        if root.childNode(withName: "htIwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwlBees(on root: SCNNode) {
        if root.childNode(withName: "htIwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwlDew(on root: SCNNode) {
        if root.childNode(withName: "htIwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwlStone(on root: SCNNode) {
        if root.childNode(withName: "htIwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwlBase(on root: SCNNode) {
        if root.childNode(withName: "htIwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
