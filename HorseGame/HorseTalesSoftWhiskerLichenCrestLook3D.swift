import SceneKit
import UIKit

/// Soft HT SoftWhiskerLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiskerLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWhjBlooms(on: root)
        addWhjStems(on: root)
        addWhjLeaves(on: root)
        addWhjBees(on: root)
        addWhjDew(on: root)
        addWhjGrass(on: root)
        addWhjButterfly(on: root)
        addWhjStone(on: root)
        addWhjSoil(on: root)
        addWhjCloth(on: root)
        addWhjBase(on: root)
        addWhjShadow(on: root)
        polishSoftWhiskerLichenCrestMaterials(on: root)
    }

    private static func addWhjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWhjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiskerLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhjStems(on root: SCNNode) {
        if root.childNode(withName: "htWhjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiskerLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWhjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiskerLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWhjBees(on root: SCNNode) {
        if root.childNode(withName: "htWhjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiskerLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhjDew(on root: SCNNode) {
        if root.childNode(withName: "htWhjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiskerLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWhjGrass(on root: SCNNode) {
        if root.childNode(withName: "htWhjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiskerLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWhjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWhjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiskerLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhjStone(on root: SCNNode) {
        if root.childNode(withName: "htWhjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiskerLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhjSoil(on root: SCNNode) {
        if root.childNode(withName: "htWhjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskerLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhjCloth(on root: SCNNode) {
        if root.childNode(withName: "htWhjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskerLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhjBase(on root: SCNNode) {
        if root.childNode(withName: "htWhjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskerLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhjShadow(on root: SCNNode) {
        if root.childNode(withName: "htWhjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskerLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiskerLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
