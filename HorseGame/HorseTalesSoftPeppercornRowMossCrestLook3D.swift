import SceneKit
import UIKit

/// Soft HT SoftPeppercornRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppercornRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGIBlooms(on: root)
        addAGIStems(on: root)
        addAGILeaves(on: root)
        addAGIBees(on: root)
        addAGIDew(on: root)
        addAGIGrass(on: root)
        addAGIButterfly(on: root)
        addAGIStone(on: root)
        addAGISoil(on: root)
        addAGICloth(on: root)
        addAGIBase(on: root)
        addAGIShadow(on: root)
        polishSoftPeppercornRowMossCrestMaterials(on: root)
    }

    private static func addAGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppercornRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGIStems(on root: SCNNode) {
        if root.childNode(withName: "htAGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppercornRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppercornRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGIBees(on root: SCNNode) {
        if root.childNode(withName: "htAGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppercornRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGIDew(on root: SCNNode) {
        if root.childNode(withName: "htAGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppercornRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppercornRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppercornRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGIStone(on root: SCNNode) {
        if root.childNode(withName: "htAGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppercornRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGISoil(on root: SCNNode) {
        if root.childNode(withName: "htAGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGICloth(on root: SCNNode) {
        if root.childNode(withName: "htAGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGIBase(on root: SCNNode) {
        if root.childNode(withName: "htAGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppercornRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
