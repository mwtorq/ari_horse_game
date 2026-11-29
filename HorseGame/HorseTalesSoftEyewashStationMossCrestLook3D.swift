import SceneKit
import UIKit

/// Soft HT SoftEyewashStationMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyewashStationMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBFBlooms(on: root)
        addEBFStems(on: root)
        addEBFLeaves(on: root)
        addEBFBees(on: root)
        addEBFDew(on: root)
        addEBFGrass(on: root)
        addEBFButterfly(on: root)
        addEBFStone(on: root)
        addEBFSoil(on: root)
        addEBFCloth(on: root)
        addEBFBase(on: root)
        addEBFShadow(on: root)
        polishSoftEyewashStationMossCrestMaterials(on: root)
    }

    private static func addEBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyewashStationMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBFStems(on root: SCNNode) {
        if root.childNode(withName: "htEBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyewashStationMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyewashStationMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBFBees(on root: SCNNode) {
        if root.childNode(withName: "htEBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyewashStationMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBFDew(on root: SCNNode) {
        if root.childNode(withName: "htEBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyewashStationMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyewashStationMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyewashStationMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBFStone(on root: SCNNode) {
        if root.childNode(withName: "htEBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyewashStationMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyewashStationMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyewashStationMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBFBase(on root: SCNNode) {
        if root.childNode(withName: "htEBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyewashStationMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyewashStationMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyewashStationMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
