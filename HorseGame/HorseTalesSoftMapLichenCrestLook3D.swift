import SceneKit
import UIKit

/// Soft HT SoftMapLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMaqBlooms(on: root)
        addMaqStems(on: root)
        addMaqLeaves(on: root)
        addMaqBees(on: root)
        addMaqDew(on: root)
        addMaqGrass(on: root)
        addMaqButterfly(on: root)
        addMaqStone(on: root)
        addMaqSoil(on: root)
        addMaqCloth(on: root)
        addMaqBase(on: root)
        addMaqShadow(on: root)
        polishSoftMapLichenCrestMaterials(on: root)
    }

    private static func addMaqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMaqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaqStems(on root: SCNNode) {
        if root.childNode(withName: "htMaqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMaqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMaqBees(on root: SCNNode) {
        if root.childNode(withName: "htMaqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaqDew(on root: SCNNode) {
        if root.childNode(withName: "htMaqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMaqGrass(on root: SCNNode) {
        if root.childNode(withName: "htMaqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMaqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMaqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaqStone(on root: SCNNode) {
        if root.childNode(withName: "htMaqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaqSoil(on root: SCNNode) {
        if root.childNode(withName: "htMaqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMapLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaqCloth(on root: SCNNode) {
        if root.childNode(withName: "htMaqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMapLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaqBase(on root: SCNNode) {
        if root.childNode(withName: "htMaqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMapLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaqShadow(on root: SCNNode) {
        if root.childNode(withName: "htMaqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMapLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
