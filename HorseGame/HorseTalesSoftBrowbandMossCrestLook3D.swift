import SceneKit
import UIKit

/// Soft HT SoftBrowbandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrowbandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWFBlooms(on: root)
        addAWFStems(on: root)
        addAWFLeaves(on: root)
        addAWFBees(on: root)
        addAWFDew(on: root)
        addAWFGrass(on: root)
        addAWFButterfly(on: root)
        addAWFStone(on: root)
        addAWFSoil(on: root)
        addAWFCloth(on: root)
        addAWFBase(on: root)
        addAWFShadow(on: root)
        polishSoftBrowbandMossCrestMaterials(on: root)
    }

    private static func addAWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrowbandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWFStems(on root: SCNNode) {
        if root.childNode(withName: "htAWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrowbandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrowbandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWFBees(on root: SCNNode) {
        if root.childNode(withName: "htAWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrowbandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWFDew(on root: SCNNode) {
        if root.childNode(withName: "htAWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrowbandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrowbandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrowbandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWFStone(on root: SCNNode) {
        if root.childNode(withName: "htAWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrowbandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrowbandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrowbandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWFBase(on root: SCNNode) {
        if root.childNode(withName: "htAWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrowbandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrowbandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrowbandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
