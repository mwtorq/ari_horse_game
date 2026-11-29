import SceneKit
import UIKit

/// Soft HT SoftEdgeSetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeSetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUZBlooms(on: root)
        addEUZStems(on: root)
        addEUZLeaves(on: root)
        addEUZBees(on: root)
        addEUZDew(on: root)
        addEUZGrass(on: root)
        addEUZButterfly(on: root)
        addEUZStone(on: root)
        addEUZSoil(on: root)
        addEUZCloth(on: root)
        addEUZBase(on: root)
        addEUZShadow(on: root)
        polishSoftEdgeSetterMossCrestMaterials(on: root)
    }

    private static func addEUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeSetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUZStems(on root: SCNNode) {
        if root.childNode(withName: "htEUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeSetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeSetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUZBees(on root: SCNNode) {
        if root.childNode(withName: "htEUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeSetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUZDew(on root: SCNNode) {
        if root.childNode(withName: "htEUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeSetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeSetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeSetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUZStone(on root: SCNNode) {
        if root.childNode(withName: "htEUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeSetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUZBase(on root: SCNNode) {
        if root.childNode(withName: "htEUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeSetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
