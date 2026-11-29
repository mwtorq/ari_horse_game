import SceneKit
import UIKit

/// Soft HT SoftHalteRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalteRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQVBlooms(on: root)
        addFQVStems(on: root)
        addFQVLeaves(on: root)
        addFQVBees(on: root)
        addFQVDew(on: root)
        addFQVGrass(on: root)
        addFQVButterfly(on: root)
        addFQVStone(on: root)
        addFQVSoil(on: root)
        addFQVCloth(on: root)
        addFQVBase(on: root)
        addFQVShadow(on: root)
        polishSoftHalteRackBarnMossCrestMaterials(on: root)
    }

    private static func addFQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalteRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQVStems(on root: SCNNode) {
        if root.childNode(withName: "htFQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalteRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalteRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQVBees(on root: SCNNode) {
        if root.childNode(withName: "htFQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalteRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQVDew(on root: SCNNode) {
        if root.childNode(withName: "htFQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalteRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalteRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalteRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQVStone(on root: SCNNode) {
        if root.childNode(withName: "htFQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalteRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalteRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalteRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQVBase(on root: SCNNode) {
        if root.childNode(withName: "htFQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalteRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalteRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalteRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
