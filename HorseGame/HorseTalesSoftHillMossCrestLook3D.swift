import SceneKit
import UIKit

/// Soft HT SoftHillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbiBlooms(on: root)
        addCbiStems(on: root)
        addCbiLeaves(on: root)
        addCbiBees(on: root)
        addCbiDew(on: root)
        addCbiGrass(on: root)
        addCbiButterfly(on: root)
        addCbiStone(on: root)
        addCbiSoil(on: root)
        addCbiCloth(on: root)
        addCbiBase(on: root)
        addCbiShadow(on: root)
        polishSoftHillMossCrestMaterials(on: root)
    }

    private static func addCbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbiStems(on root: SCNNode) {
        if root.childNode(withName: "htCbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbiBees(on root: SCNNode) {
        if root.childNode(withName: "htCbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbiDew(on root: SCNNode) {
        if root.childNode(withName: "htCbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbiStone(on root: SCNNode) {
        if root.childNode(withName: "htCbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbiBase(on root: SCNNode) {
        if root.childNode(withName: "htCbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
