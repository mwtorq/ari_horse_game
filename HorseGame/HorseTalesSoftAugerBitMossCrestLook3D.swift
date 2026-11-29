import SceneKit
import UIKit

/// Soft HT SoftAugerBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAugerBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDSBlooms(on: root)
        addDDSStems(on: root)
        addDDSLeaves(on: root)
        addDDSBees(on: root)
        addDDSDew(on: root)
        addDDSGrass(on: root)
        addDDSButterfly(on: root)
        addDDSStone(on: root)
        addDDSSoil(on: root)
        addDDSCloth(on: root)
        addDDSBase(on: root)
        addDDSShadow(on: root)
        polishSoftAugerBitMossCrestMaterials(on: root)
    }

    private static func addDDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAugerBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDSStems(on root: SCNNode) {
        if root.childNode(withName: "htDDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAugerBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAugerBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDSBees(on root: SCNNode) {
        if root.childNode(withName: "htDDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAugerBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDSDew(on root: SCNNode) {
        if root.childNode(withName: "htDDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAugerBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAugerBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAugerBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDSStone(on root: SCNNode) {
        if root.childNode(withName: "htDDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAugerBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAugerBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAugerBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDSBase(on root: SCNNode) {
        if root.childNode(withName: "htDDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAugerBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAugerBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAugerBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
