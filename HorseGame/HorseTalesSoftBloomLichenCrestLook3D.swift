import SceneKit
import UIKit

/// Soft HT SoftBloomLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBloomLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBltBlooms(on: root)
        addBltStems(on: root)
        addBltLeaves(on: root)
        addBltBees(on: root)
        addBltDew(on: root)
        addBltGrass(on: root)
        addBltButterfly(on: root)
        addBltStone(on: root)
        addBltSoil(on: root)
        addBltCloth(on: root)
        addBltBase(on: root)
        addBltShadow(on: root)
        polishSoftBloomLichenCrestMaterials(on: root)
    }

    private static func addBltBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBltBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBloomLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBltStems(on root: SCNNode) {
        if root.childNode(withName: "htBltStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBloomLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBltLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBltLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBloomLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBltBees(on root: SCNNode) {
        if root.childNode(withName: "htBltBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBloomLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBltDew(on root: SCNNode) {
        if root.childNode(withName: "htBltDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBloomLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBltGrass(on root: SCNNode) {
        if root.childNode(withName: "htBltGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBloomLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBltButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBltButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBloomLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBltStone(on root: SCNNode) {
        if root.childNode(withName: "htBltStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBloomLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBltSoil(on root: SCNNode) {
        if root.childNode(withName: "htBltSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBloomLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBltCloth(on root: SCNNode) {
        if root.childNode(withName: "htBltCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBloomLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBltBase(on root: SCNNode) {
        if root.childNode(withName: "htBltBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBloomLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBltShadow(on root: SCNNode) {
        if root.childNode(withName: "htBltShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBltShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBloomLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBloomLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
