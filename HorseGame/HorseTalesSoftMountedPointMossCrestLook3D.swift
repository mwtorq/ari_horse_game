import SceneKit
import UIKit

/// Soft HT SoftMountedPointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountedPointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKZBlooms(on: root)
        addEKZStems(on: root)
        addEKZLeaves(on: root)
        addEKZBees(on: root)
        addEKZDew(on: root)
        addEKZGrass(on: root)
        addEKZButterfly(on: root)
        addEKZStone(on: root)
        addEKZSoil(on: root)
        addEKZCloth(on: root)
        addEKZBase(on: root)
        addEKZShadow(on: root)
        polishSoftMountedPointMossCrestMaterials(on: root)
    }

    private static func addEKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountedPointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKZStems(on root: SCNNode) {
        if root.childNode(withName: "htEKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountedPointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountedPointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKZBees(on root: SCNNode) {
        if root.childNode(withName: "htEKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountedPointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKZDew(on root: SCNNode) {
        if root.childNode(withName: "htEKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountedPointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountedPointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountedPointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKZStone(on root: SCNNode) {
        if root.childNode(withName: "htEKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountedPointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMountedPointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMountedPointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKZBase(on root: SCNNode) {
        if root.childNode(withName: "htEKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMountedPointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMountedPointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountedPointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
