import SceneKit
import UIKit

/// Soft HT SoftSledgeHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSledgeHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDNBlooms(on: root)
        addCDNStems(on: root)
        addCDNLeaves(on: root)
        addCDNBees(on: root)
        addCDNDew(on: root)
        addCDNGrass(on: root)
        addCDNButterfly(on: root)
        addCDNStone(on: root)
        addCDNSoil(on: root)
        addCDNCloth(on: root)
        addCDNBase(on: root)
        addCDNShadow(on: root)
        polishSoftSledgeHeadMossCrestMaterials(on: root)
    }

    private static func addCDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSledgeHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDNStems(on root: SCNNode) {
        if root.childNode(withName: "htCDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSledgeHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSledgeHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDNBees(on root: SCNNode) {
        if root.childNode(withName: "htCDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSledgeHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDNDew(on root: SCNNode) {
        if root.childNode(withName: "htCDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSledgeHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSledgeHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSledgeHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDNStone(on root: SCNNode) {
        if root.childNode(withName: "htCDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSledgeHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDNBase(on root: SCNNode) {
        if root.childNode(withName: "htCDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSledgeHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
