import SceneKit
import UIKit

/// Soft HT SoftFolioseLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFolioseLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVewBlooms(on: root)
        addVewStems(on: root)
        addVewLeaves(on: root)
        addVewBees(on: root)
        addVewDew(on: root)
        addVewGrass(on: root)
        addVewButterfly(on: root)
        addVewStone(on: root)
        addVewSoil(on: root)
        addVewCloth(on: root)
        addVewBase(on: root)
        addVewShadow(on: root)
        polishSoftFolioseLichenCrestMaterials(on: root)
    }

    private static func addVewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFolioseLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVewStems(on root: SCNNode) {
        if root.childNode(withName: "htVewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFolioseLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFolioseLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVewBees(on root: SCNNode) {
        if root.childNode(withName: "htVewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFolioseLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVewDew(on root: SCNNode) {
        if root.childNode(withName: "htVewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFolioseLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVewGrass(on root: SCNNode) {
        if root.childNode(withName: "htVewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFolioseLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFolioseLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVewStone(on root: SCNNode) {
        if root.childNode(withName: "htVewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFolioseLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVewSoil(on root: SCNNode) {
        if root.childNode(withName: "htVewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFolioseLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVewCloth(on root: SCNNode) {
        if root.childNode(withName: "htVewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFolioseLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVewBase(on root: SCNNode) {
        if root.childNode(withName: "htVewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFolioseLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVewShadow(on root: SCNNode) {
        if root.childNode(withName: "htVewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVewShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFolioseLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFolioseLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
