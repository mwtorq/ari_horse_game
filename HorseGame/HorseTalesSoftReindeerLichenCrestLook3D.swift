import SceneKit
import UIKit

/// Soft HT SoftReindeerLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReindeerLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRejBlooms(on: root)
        addRejStems(on: root)
        addRejLeaves(on: root)
        addRejBees(on: root)
        addRejDew(on: root)
        addRejGrass(on: root)
        addRejButterfly(on: root)
        addRejStone(on: root)
        addRejSoil(on: root)
        addRejCloth(on: root)
        addRejBase(on: root)
        addRejShadow(on: root)
        polishSoftReindeerLichenCrestMaterials(on: root)
    }

    private static func addRejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReindeerLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRejStems(on root: SCNNode) {
        if root.childNode(withName: "htRejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReindeerLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReindeerLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRejBees(on root: SCNNode) {
        if root.childNode(withName: "htRejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReindeerLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRejDew(on root: SCNNode) {
        if root.childNode(withName: "htRejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReindeerLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRejGrass(on root: SCNNode) {
        if root.childNode(withName: "htRejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReindeerLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReindeerLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRejStone(on root: SCNNode) {
        if root.childNode(withName: "htRejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReindeerLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRejSoil(on root: SCNNode) {
        if root.childNode(withName: "htRejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReindeerLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRejCloth(on root: SCNNode) {
        if root.childNode(withName: "htRejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReindeerLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRejBase(on root: SCNNode) {
        if root.childNode(withName: "htRejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReindeerLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRejShadow(on root: SCNNode) {
        if root.childNode(withName: "htRejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRejShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReindeerLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReindeerLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
