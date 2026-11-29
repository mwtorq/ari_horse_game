import SceneKit
import UIKit

/// Soft HT SoftOxerWingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxerWingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYSBlooms(on: root)
        addAYSStems(on: root)
        addAYSLeaves(on: root)
        addAYSBees(on: root)
        addAYSDew(on: root)
        addAYSGrass(on: root)
        addAYSButterfly(on: root)
        addAYSStone(on: root)
        addAYSSoil(on: root)
        addAYSCloth(on: root)
        addAYSBase(on: root)
        addAYSShadow(on: root)
        polishSoftOxerWingMossCrestMaterials(on: root)
    }

    private static func addAYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxerWingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYSStems(on root: SCNNode) {
        if root.childNode(withName: "htAYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxerWingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxerWingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYSBees(on root: SCNNode) {
        if root.childNode(withName: "htAYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxerWingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYSDew(on root: SCNNode) {
        if root.childNode(withName: "htAYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxerWingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxerWingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxerWingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYSStone(on root: SCNNode) {
        if root.childNode(withName: "htAYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxerWingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxerWingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxerWingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYSBase(on root: SCNNode) {
        if root.childNode(withName: "htAYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxerWingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYSShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxerWingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxerWingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
