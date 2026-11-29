import SceneKit
import UIKit

/// Soft HT SoftDavisBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDavisBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHTBlooms(on: root)
        addCHTStems(on: root)
        addCHTLeaves(on: root)
        addCHTBees(on: root)
        addCHTDew(on: root)
        addCHTGrass(on: root)
        addCHTButterfly(on: root)
        addCHTStone(on: root)
        addCHTSoil(on: root)
        addCHTCloth(on: root)
        addCHTBase(on: root)
        addCHTShadow(on: root)
        polishSoftDavisBootMossCrestMaterials(on: root)
    }

    private static func addCHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDavisBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHTStems(on root: SCNNode) {
        if root.childNode(withName: "htCHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDavisBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDavisBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHTBees(on root: SCNNode) {
        if root.childNode(withName: "htCHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDavisBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHTDew(on root: SCNNode) {
        if root.childNode(withName: "htCHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDavisBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDavisBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDavisBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHTStone(on root: SCNNode) {
        if root.childNode(withName: "htCHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDavisBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDavisBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDavisBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHTBase(on root: SCNNode) {
        if root.childNode(withName: "htCHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDavisBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDavisBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDavisBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
