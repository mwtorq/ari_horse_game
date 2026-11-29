import SceneKit
import UIKit

/// Soft HT SoftBootCoverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootCoverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGIBlooms(on: root)
        addGGIStems(on: root)
        addGGILeaves(on: root)
        addGGIBees(on: root)
        addGGIDew(on: root)
        addGGIGrass(on: root)
        addGGIButterfly(on: root)
        addGGIStone(on: root)
        addGGISoil(on: root)
        addGGICloth(on: root)
        addGGIBase(on: root)
        addGGIShadow(on: root)
        polishSoftBootCoverBarnMossCrestMaterials(on: root)
    }

    private static func addGGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootCoverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGIStems(on root: SCNNode) {
        if root.childNode(withName: "htGGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootCoverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootCoverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGIBees(on root: SCNNode) {
        if root.childNode(withName: "htGGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootCoverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGIDew(on root: SCNNode) {
        if root.childNode(withName: "htGGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootCoverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootCoverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootCoverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGIStone(on root: SCNNode) {
        if root.childNode(withName: "htGGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootCoverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGISoil(on root: SCNNode) {
        if root.childNode(withName: "htGGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootCoverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGICloth(on root: SCNNode) {
        if root.childNode(withName: "htGGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootCoverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGIBase(on root: SCNNode) {
        if root.childNode(withName: "htGGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootCoverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootCoverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootCoverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
