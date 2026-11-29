import SceneKit
import UIKit

/// Soft HT SoftJoePyeWeedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeWeedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addJpfBlooms(on: root)
        addJpfStems(on: root)
        addJpfLeaves(on: root)
        addJpfBees(on: root)
        addJpfDew(on: root)
        addJpfGrass(on: root)
        addJpfButterfly(on: root)
        addJpfStone(on: root)
        addJpfSoil(on: root)
        addJpfCloth(on: root)
        addJpfBase(on: root)
        addJpfShadow(on: root)
        polishSoftJoePyeWeedLeafMaterials(on: root)
    }

    private static func addJpfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeWeedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpfStems(on root: SCNNode) {
        if root.childNode(withName: "htJpfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeWeedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeWeedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpfBees(on root: SCNNode) {
        if root.childNode(withName: "htJpfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeWeedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpfDew(on root: SCNNode) {
        if root.childNode(withName: "htJpfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeWeedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpfGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeWeedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeWeedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpfStone(on root: SCNNode) {
        if root.childNode(withName: "htJpfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeWeedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpfSoil(on root: SCNNode) {
        if root.childNode(withName: "htJpfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpfCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpfBase(on root: SCNNode) {
        if root.childNode(withName: "htJpfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpfShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeWeedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
