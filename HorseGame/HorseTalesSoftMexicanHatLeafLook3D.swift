import SceneKit
import UIKit

/// Soft HT SoftMexicanHatLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMexicanHatLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMhlBlooms(on: root)
        addMhlStems(on: root)
        addMhlLeaves(on: root)
        addMhlBees(on: root)
        addMhlDew(on: root)
        addMhlGrass(on: root)
        addMhlButterfly(on: root)
        addMhlStone(on: root)
        addMhlSoil(on: root)
        addMhlCloth(on: root)
        addMhlBase(on: root)
        addMhlShadow(on: root)
        polishSoftMexicanHatLeafMaterials(on: root)
    }

    private static func addMhlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMexicanHatLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhlStems(on root: SCNNode) {
        if root.childNode(withName: "htMhlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMexicanHatLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMexicanHatLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhlBees(on root: SCNNode) {
        if root.childNode(withName: "htMhlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMexicanHatLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhlDew(on root: SCNNode) {
        if root.childNode(withName: "htMhlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMexicanHatLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhlGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMexicanHatLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMexicanHatLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhlStone(on root: SCNNode) {
        if root.childNode(withName: "htMhlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMexicanHatLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhlSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhlCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhlBase(on root: SCNNode) {
        if root.childNode(withName: "htMhlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhlShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMexicanHatLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
