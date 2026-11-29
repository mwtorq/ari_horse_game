import SceneKit
import UIKit

/// Soft HT SoftSlottedSpoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlottedSpoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVNBlooms(on: root)
        addDVNStems(on: root)
        addDVNLeaves(on: root)
        addDVNBees(on: root)
        addDVNDew(on: root)
        addDVNGrass(on: root)
        addDVNButterfly(on: root)
        addDVNStone(on: root)
        addDVNSoil(on: root)
        addDVNCloth(on: root)
        addDVNBase(on: root)
        addDVNShadow(on: root)
        polishSoftSlottedSpoonMossCrestMaterials(on: root)
    }

    private static func addDVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlottedSpoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVNStems(on root: SCNNode) {
        if root.childNode(withName: "htDVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlottedSpoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlottedSpoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVNBees(on root: SCNNode) {
        if root.childNode(withName: "htDVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlottedSpoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVNDew(on root: SCNNode) {
        if root.childNode(withName: "htDVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlottedSpoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlottedSpoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlottedSpoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVNStone(on root: SCNNode) {
        if root.childNode(withName: "htDVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlottedSpoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSlottedSpoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSlottedSpoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVNBase(on root: SCNNode) {
        if root.childNode(withName: "htDVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSlottedSpoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSlottedSpoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlottedSpoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
