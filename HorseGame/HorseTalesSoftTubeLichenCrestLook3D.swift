import SceneKit
import UIKit

/// Soft HT SoftTubeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTucBlooms(on: root)
        addTucStems(on: root)
        addTucLeaves(on: root)
        addTucBees(on: root)
        addTucDew(on: root)
        addTucGrass(on: root)
        addTucButterfly(on: root)
        addTucStone(on: root)
        addTucSoil(on: root)
        addTucCloth(on: root)
        addTucBase(on: root)
        addTucShadow(on: root)
        polishSoftTubeLichenCrestMaterials(on: root)
    }

    private static func addTucBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTucBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTucStems(on root: SCNNode) {
        if root.childNode(withName: "htTucStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTucLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTucLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTucBees(on root: SCNNode) {
        if root.childNode(withName: "htTucBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTucDew(on root: SCNNode) {
        if root.childNode(withName: "htTucDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTucGrass(on root: SCNNode) {
        if root.childNode(withName: "htTucGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTucButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTucButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTucStone(on root: SCNNode) {
        if root.childNode(withName: "htTucStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTucSoil(on root: SCNNode) {
        if root.childNode(withName: "htTucSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTucCloth(on root: SCNNode) {
        if root.childNode(withName: "htTucCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTucBase(on root: SCNNode) {
        if root.childNode(withName: "htTucBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTucShadow(on root: SCNNode) {
        if root.childNode(withName: "htTucShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTucShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
