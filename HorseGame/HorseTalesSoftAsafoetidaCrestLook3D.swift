import SceneKit
import UIKit

/// Soft HT SoftAsafoetidaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsafoetidaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsfBlooms(on: root)
        addAsfStems(on: root)
        addAsfLeaves(on: root)
        addAsfBees(on: root)
        addAsfDew(on: root)
        addAsfGrass(on: root)
        addAsfButterfly(on: root)
        addAsfStone(on: root)
        addAsfSoil(on: root)
        addAsfCloth(on: root)
        addAsfBase(on: root)
        addAsfShadow(on: root)
        polishSoftAsafoetidaCrestMaterials(on: root)
    }

    private static func addAsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsafoetidaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsfStems(on root: SCNNode) {
        if root.childNode(withName: "htAsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsafoetidaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsafoetidaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsfBees(on root: SCNNode) {
        if root.childNode(withName: "htAsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsafoetidaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsfDew(on root: SCNNode) {
        if root.childNode(withName: "htAsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsafoetidaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsafoetidaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsafoetidaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsfStone(on root: SCNNode) {
        if root.childNode(withName: "htAsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsafoetidaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsafoetidaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsafoetidaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsfBase(on root: SCNNode) {
        if root.childNode(withName: "htAsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsafoetidaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsafoetidaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsafoetidaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
