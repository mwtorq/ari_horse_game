import SceneKit
import UIKit

/// Soft HT SoftKeyholeBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeyholeBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPNBlooms(on: root)
        addAPNStems(on: root)
        addAPNLeaves(on: root)
        addAPNBees(on: root)
        addAPNDew(on: root)
        addAPNGrass(on: root)
        addAPNButterfly(on: root)
        addAPNStone(on: root)
        addAPNSoil(on: root)
        addAPNCloth(on: root)
        addAPNBase(on: root)
        addAPNShadow(on: root)
        polishSoftKeyholeBedMossCrestMaterials(on: root)
    }

    private static func addAPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeyholeBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPNStems(on root: SCNNode) {
        if root.childNode(withName: "htAPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeyholeBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeyholeBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPNBees(on root: SCNNode) {
        if root.childNode(withName: "htAPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeyholeBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPNDew(on root: SCNNode) {
        if root.childNode(withName: "htAPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeyholeBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeyholeBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeyholeBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPNStone(on root: SCNNode) {
        if root.childNode(withName: "htAPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeyholeBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKeyholeBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKeyholeBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPNBase(on root: SCNNode) {
        if root.childNode(withName: "htAPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKeyholeBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKeyholeBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeyholeBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
