import SceneKit
import UIKit

/// Soft HT SoftChalkLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChrBlooms(on: root)
        addChrStems(on: root)
        addChrLeaves(on: root)
        addChrBees(on: root)
        addChrDew(on: root)
        addChrGrass(on: root)
        addChrButterfly(on: root)
        addChrStone(on: root)
        addChrSoil(on: root)
        addChrCloth(on: root)
        addChrBase(on: root)
        addChrShadow(on: root)
        polishSoftChalkLichenCrestMaterials(on: root)
    }

    private static func addChrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChrStems(on root: SCNNode) {
        if root.childNode(withName: "htChrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChrBees(on root: SCNNode) {
        if root.childNode(withName: "htChrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChrDew(on root: SCNNode) {
        if root.childNode(withName: "htChrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChrGrass(on root: SCNNode) {
        if root.childNode(withName: "htChrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChrStone(on root: SCNNode) {
        if root.childNode(withName: "htChrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChrSoil(on root: SCNNode) {
        if root.childNode(withName: "htChrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChrCloth(on root: SCNNode) {
        if root.childNode(withName: "htChrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChrBase(on root: SCNNode) {
        if root.childNode(withName: "htChrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChrShadow(on root: SCNNode) {
        if root.childNode(withName: "htChrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChrShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
