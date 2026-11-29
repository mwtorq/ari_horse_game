import SceneKit
import UIKit

/// Soft HT SoftGinsengCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGinsengCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGioBlooms(on: root)
        addGioStems(on: root)
        addGioLeaves(on: root)
        addGioBees(on: root)
        addGioDew(on: root)
        addGioGrass(on: root)
        addGioButterfly(on: root)
        addGioStone(on: root)
        addGioSoil(on: root)
        addGioCloth(on: root)
        addGioBase(on: root)
        addGioShadow(on: root)
        polishSoftGinsengCrestMaterials(on: root)
    }

    private static func addGioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGinsengCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGioStems(on root: SCNNode) {
        if root.childNode(withName: "htGioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGinsengCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGinsengCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGioBees(on root: SCNNode) {
        if root.childNode(withName: "htGioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGinsengCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGioDew(on root: SCNNode) {
        if root.childNode(withName: "htGioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGinsengCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGioGrass(on root: SCNNode) {
        if root.childNode(withName: "htGioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGinsengCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGinsengCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGioStone(on root: SCNNode) {
        if root.childNode(withName: "htGioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGinsengCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGioSoil(on root: SCNNode) {
        if root.childNode(withName: "htGioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGinsengCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGioCloth(on root: SCNNode) {
        if root.childNode(withName: "htGioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGinsengCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGioBase(on root: SCNNode) {
        if root.childNode(withName: "htGioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGinsengCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGioShadow(on root: SCNNode) {
        if root.childNode(withName: "htGioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGioShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGinsengCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGinsengCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
