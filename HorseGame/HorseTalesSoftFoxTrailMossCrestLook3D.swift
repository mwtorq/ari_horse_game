import SceneKit
import UIKit

/// Soft HT SoftFoxTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTiqBlooms(on: root)
        addTiqStems(on: root)
        addTiqLeaves(on: root)
        addTiqBees(on: root)
        addTiqDew(on: root)
        addTiqGrass(on: root)
        addTiqButterfly(on: root)
        addTiqStone(on: root)
        addTiqSoil(on: root)
        addTiqCloth(on: root)
        addTiqBase(on: root)
        addTiqShadow(on: root)
        polishSoftFoxTrailMossCrestMaterials(on: root)
    }

    private static func addTiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiqStems(on root: SCNNode) {
        if root.childNode(withName: "htTiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTiqBees(on root: SCNNode) {
        if root.childNode(withName: "htTiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiqDew(on root: SCNNode) {
        if root.childNode(withName: "htTiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htTiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiqStone(on root: SCNNode) {
        if root.childNode(withName: "htTiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htTiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htTiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiqBase(on root: SCNNode) {
        if root.childNode(withName: "htTiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htTiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
