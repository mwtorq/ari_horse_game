import SceneKit
import UIKit

/// Soft HT SoftCalicoAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalicoAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCalBlooms(on: root)
        addCalStems(on: root)
        addCalLeaves(on: root)
        addCalBees(on: root)
        addCalDew(on: root)
        addCalGrass(on: root)
        addCalButterfly(on: root)
        addCalStone(on: root)
        addCalSoil(on: root)
        addCalCloth(on: root)
        addCalBase(on: root)
        addCalShadow(on: root)
        polishSoftCalicoAsterLeafMaterials(on: root)
    }

    private static func addCalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalicoAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCalStems(on root: SCNNode) {
        if root.childNode(withName: "htCalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalicoAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalicoAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCalBees(on root: SCNNode) {
        if root.childNode(withName: "htCalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalicoAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCalDew(on root: SCNNode) {
        if root.childNode(withName: "htCalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalicoAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCalGrass(on root: SCNNode) {
        if root.childNode(withName: "htCalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalicoAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalicoAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCalStone(on root: SCNNode) {
        if root.childNode(withName: "htCalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalicoAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCalSoil(on root: SCNNode) {
        if root.childNode(withName: "htCalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCalCloth(on root: SCNNode) {
        if root.childNode(withName: "htCalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCalBase(on root: SCNNode) {
        if root.childNode(withName: "htCalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCalShadow(on root: SCNNode) {
        if root.childNode(withName: "htCalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCalShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalicoAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
