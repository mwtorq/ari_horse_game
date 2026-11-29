import SceneKit
import UIKit

/// Soft HT SoftRingLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRingLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRinBlooms(on: root)
        addRinStems(on: root)
        addRinLeaves(on: root)
        addRinBees(on: root)
        addRinDew(on: root)
        addRinGrass(on: root)
        addRinButterfly(on: root)
        addRinStone(on: root)
        addRinSoil(on: root)
        addRinCloth(on: root)
        addRinBase(on: root)
        addRinShadow(on: root)
        polishSoftRingLichenCrestMaterials(on: root)
    }

    private static func addRinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRingLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRinStems(on root: SCNNode) {
        if root.childNode(withName: "htRinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRingLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRingLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRinBees(on root: SCNNode) {
        if root.childNode(withName: "htRinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRingLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRinDew(on root: SCNNode) {
        if root.childNode(withName: "htRinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRingLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRinGrass(on root: SCNNode) {
        if root.childNode(withName: "htRinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRingLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRingLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRinStone(on root: SCNNode) {
        if root.childNode(withName: "htRinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRingLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRinSoil(on root: SCNNode) {
        if root.childNode(withName: "htRinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRingLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRinCloth(on root: SCNNode) {
        if root.childNode(withName: "htRinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRingLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRinBase(on root: SCNNode) {
        if root.childNode(withName: "htRinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRingLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRinShadow(on root: SCNNode) {
        if root.childNode(withName: "htRinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRinShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRingLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRingLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
