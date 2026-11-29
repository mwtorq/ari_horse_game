import SceneKit
import UIKit

/// Soft HT SoftWireNutPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireNutPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEFBlooms(on: root)
        addEEFStems(on: root)
        addEEFLeaves(on: root)
        addEEFBees(on: root)
        addEEFDew(on: root)
        addEEFGrass(on: root)
        addEEFButterfly(on: root)
        addEEFStone(on: root)
        addEEFSoil(on: root)
        addEEFCloth(on: root)
        addEEFBase(on: root)
        addEEFShadow(on: root)
        polishSoftWireNutPackMossCrestMaterials(on: root)
    }

    private static func addEEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireNutPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEFStems(on root: SCNNode) {
        if root.childNode(withName: "htEEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireNutPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireNutPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEFBees(on root: SCNNode) {
        if root.childNode(withName: "htEEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireNutPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEFDew(on root: SCNNode) {
        if root.childNode(withName: "htEEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireNutPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireNutPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireNutPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEFStone(on root: SCNNode) {
        if root.childNode(withName: "htEEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireNutPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWireNutPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWireNutPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEFBase(on root: SCNNode) {
        if root.childNode(withName: "htEEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWireNutPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWireNutPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireNutPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
