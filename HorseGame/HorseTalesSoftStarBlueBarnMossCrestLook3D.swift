import SceneKit
import UIKit

/// Soft HT SoftStarBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPZBlooms(on: root)
        addJPZStems(on: root)
        addJPZLeaves(on: root)
        addJPZBees(on: root)
        addJPZDew(on: root)
        addJPZGrass(on: root)
        addJPZButterfly(on: root)
        addJPZStone(on: root)
        addJPZSoil(on: root)
        addJPZCloth(on: root)
        addJPZBase(on: root)
        addJPZShadow(on: root)
        polishSoftStarBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPZStems(on root: SCNNode) {
        if root.childNode(withName: "htJPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPZBees(on root: SCNNode) {
        if root.childNode(withName: "htJPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPZDew(on root: SCNNode) {
        if root.childNode(withName: "htJPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPZStone(on root: SCNNode) {
        if root.childNode(withName: "htJPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPZBase(on root: SCNNode) {
        if root.childNode(withName: "htJPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
