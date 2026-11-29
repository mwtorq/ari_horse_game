import SceneKit
import UIKit

/// Soft HT SoftDogLichenFormCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogLichenFormCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZsiBlooms(on: root)
        addZsiStems(on: root)
        addZsiLeaves(on: root)
        addZsiBees(on: root)
        addZsiDew(on: root)
        addZsiGrass(on: root)
        addZsiButterfly(on: root)
        addZsiStone(on: root)
        addZsiSoil(on: root)
        addZsiCloth(on: root)
        addZsiBase(on: root)
        addZsiShadow(on: root)
        polishSoftDogLichenFormCrestMaterials(on: root)
    }

    private static func addZsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogLichenFormCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsiStems(on root: SCNNode) {
        if root.childNode(withName: "htZsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogLichenFormCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogLichenFormCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZsiBees(on root: SCNNode) {
        if root.childNode(withName: "htZsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogLichenFormCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsiDew(on root: SCNNode) {
        if root.childNode(withName: "htZsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogLichenFormCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogLichenFormCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogLichenFormCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsiStone(on root: SCNNode) {
        if root.childNode(withName: "htZsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogLichenFormCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDogLichenFormCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDogLichenFormCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsiBase(on root: SCNNode) {
        if root.childNode(withName: "htZsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDogLichenFormCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDogLichenFormCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogLichenFormCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
