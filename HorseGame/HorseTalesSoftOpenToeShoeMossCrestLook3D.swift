import SceneKit
import UIKit

/// Soft HT SoftOpenToeShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpenToeShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGIBlooms(on: root)
        addCGIStems(on: root)
        addCGILeaves(on: root)
        addCGIBees(on: root)
        addCGIDew(on: root)
        addCGIGrass(on: root)
        addCGIButterfly(on: root)
        addCGIStone(on: root)
        addCGISoil(on: root)
        addCGICloth(on: root)
        addCGIBase(on: root)
        addCGIShadow(on: root)
        polishSoftOpenToeShoeMossCrestMaterials(on: root)
    }

    private static func addCGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpenToeShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGIStems(on root: SCNNode) {
        if root.childNode(withName: "htCGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpenToeShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpenToeShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGIBees(on root: SCNNode) {
        if root.childNode(withName: "htCGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpenToeShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGIDew(on root: SCNNode) {
        if root.childNode(withName: "htCGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpenToeShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpenToeShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpenToeShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGIStone(on root: SCNNode) {
        if root.childNode(withName: "htCGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpenToeShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGISoil(on root: SCNNode) {
        if root.childNode(withName: "htCGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOpenToeShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGICloth(on root: SCNNode) {
        if root.childNode(withName: "htCGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOpenToeShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGIBase(on root: SCNNode) {
        if root.childNode(withName: "htCGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOpenToeShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOpenToeShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpenToeShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
