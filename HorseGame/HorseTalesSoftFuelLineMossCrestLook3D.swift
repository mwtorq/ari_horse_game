import SceneKit
import UIKit

/// Soft HT SoftFuelLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuelLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRSBlooms(on: root)
        addCRSStems(on: root)
        addCRSLeaves(on: root)
        addCRSBees(on: root)
        addCRSDew(on: root)
        addCRSGrass(on: root)
        addCRSButterfly(on: root)
        addCRSStone(on: root)
        addCRSSoil(on: root)
        addCRSCloth(on: root)
        addCRSBase(on: root)
        addCRSShadow(on: root)
        polishSoftFuelLineMossCrestMaterials(on: root)
    }

    private static func addCRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuelLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRSStems(on root: SCNNode) {
        if root.childNode(withName: "htCRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuelLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuelLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRSBees(on root: SCNNode) {
        if root.childNode(withName: "htCRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuelLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRSDew(on root: SCNNode) {
        if root.childNode(withName: "htCRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuelLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuelLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuelLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRSStone(on root: SCNNode) {
        if root.childNode(withName: "htCRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuelLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuelLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuelLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRSBase(on root: SCNNode) {
        if root.childNode(withName: "htCRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuelLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuelLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuelLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
