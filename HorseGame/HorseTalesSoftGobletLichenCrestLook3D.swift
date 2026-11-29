import SceneKit
import UIKit

/// Soft HT SoftGobletLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGobletLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGobBlooms(on: root)
        addGobStems(on: root)
        addGobLeaves(on: root)
        addGobBees(on: root)
        addGobDew(on: root)
        addGobGrass(on: root)
        addGobButterfly(on: root)
        addGobStone(on: root)
        addGobSoil(on: root)
        addGobCloth(on: root)
        addGobBase(on: root)
        addGobShadow(on: root)
        polishSoftGobletLichenCrestMaterials(on: root)
    }

    private static func addGobBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGobBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGobletLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGobStems(on root: SCNNode) {
        if root.childNode(withName: "htGobStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGobletLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGobLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGobLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGobletLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGobBees(on root: SCNNode) {
        if root.childNode(withName: "htGobBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGobletLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGobDew(on root: SCNNode) {
        if root.childNode(withName: "htGobDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGobletLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGobGrass(on root: SCNNode) {
        if root.childNode(withName: "htGobGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGobletLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGobButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGobButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGobletLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGobStone(on root: SCNNode) {
        if root.childNode(withName: "htGobStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGobletLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGobSoil(on root: SCNNode) {
        if root.childNode(withName: "htGobSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGobletLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGobCloth(on root: SCNNode) {
        if root.childNode(withName: "htGobCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGobletLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGobBase(on root: SCNNode) {
        if root.childNode(withName: "htGobBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGobletLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGobShadow(on root: SCNNode) {
        if root.childNode(withName: "htGobShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGobShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGobletLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGobletLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
