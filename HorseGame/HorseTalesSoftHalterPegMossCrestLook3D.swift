import SceneKit
import UIKit

/// Soft HT SoftHalterPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSIBlooms(on: root)
        addHSIStems(on: root)
        addHSILeaves(on: root)
        addHSIBees(on: root)
        addHSIDew(on: root)
        addHSIGrass(on: root)
        addHSIButterfly(on: root)
        addHSIStone(on: root)
        addHSISoil(on: root)
        addHSICloth(on: root)
        addHSIBase(on: root)
        addHSIShadow(on: root)
        polishSoftHalterPegMossCrestMaterials(on: root)
    }

    private static func addHSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSIStems(on root: SCNNode) {
        if root.childNode(withName: "htHSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSIBees(on root: SCNNode) {
        if root.childNode(withName: "htHSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSIDew(on root: SCNNode) {
        if root.childNode(withName: "htHSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSIStone(on root: SCNNode) {
        if root.childNode(withName: "htHSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSISoil(on root: SCNNode) {
        if root.childNode(withName: "htHSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSICloth(on root: SCNNode) {
        if root.childNode(withName: "htHSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSIBase(on root: SCNNode) {
        if root.childNode(withName: "htHSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
