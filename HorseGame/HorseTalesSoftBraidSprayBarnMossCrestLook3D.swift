import SceneKit
import UIKit

/// Soft HT SoftBraidSprayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBraidSprayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSRBlooms(on: root)
        addFSRStems(on: root)
        addFSRLeaves(on: root)
        addFSRBees(on: root)
        addFSRDew(on: root)
        addFSRGrass(on: root)
        addFSRButterfly(on: root)
        addFSRStone(on: root)
        addFSRSoil(on: root)
        addFSRCloth(on: root)
        addFSRBase(on: root)
        addFSRShadow(on: root)
        polishSoftBraidSprayBarnMossCrestMaterials(on: root)
    }

    private static func addFSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBraidSprayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSRStems(on root: SCNNode) {
        if root.childNode(withName: "htFSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBraidSprayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBraidSprayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSRBees(on root: SCNNode) {
        if root.childNode(withName: "htFSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBraidSprayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSRDew(on root: SCNNode) {
        if root.childNode(withName: "htFSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBraidSprayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBraidSprayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBraidSprayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSRStone(on root: SCNNode) {
        if root.childNode(withName: "htFSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBraidSprayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidSprayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidSprayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSRBase(on root: SCNNode) {
        if root.childNode(withName: "htFSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidSprayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidSprayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBraidSprayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
