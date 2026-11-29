import SceneKit
import UIKit

/// Soft HT SoftPinchPointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinchPointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKZBlooms(on: root)
        addDKZStems(on: root)
        addDKZLeaves(on: root)
        addDKZBees(on: root)
        addDKZDew(on: root)
        addDKZGrass(on: root)
        addDKZButterfly(on: root)
        addDKZStone(on: root)
        addDKZSoil(on: root)
        addDKZCloth(on: root)
        addDKZBase(on: root)
        addDKZShadow(on: root)
        polishSoftPinchPointMossCrestMaterials(on: root)
    }

    private static func addDKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinchPointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKZStems(on root: SCNNode) {
        if root.childNode(withName: "htDKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinchPointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinchPointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKZBees(on root: SCNNode) {
        if root.childNode(withName: "htDKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinchPointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKZDew(on root: SCNNode) {
        if root.childNode(withName: "htDKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinchPointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinchPointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinchPointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKZStone(on root: SCNNode) {
        if root.childNode(withName: "htDKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinchPointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPinchPointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPinchPointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKZBase(on root: SCNNode) {
        if root.childNode(withName: "htDKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPinchPointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPinchPointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinchPointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
