import SceneKit
import UIKit

/// Soft HT SoftNeedleFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDFBlooms(on: root)
        addKDFStems(on: root)
        addKDFLeaves(on: root)
        addKDFBees(on: root)
        addKDFDew(on: root)
        addKDFGrass(on: root)
        addKDFButterfly(on: root)
        addKDFStone(on: root)
        addKDFSoil(on: root)
        addKDFCloth(on: root)
        addKDFBase(on: root)
        addKDFShadow(on: root)
        polishSoftNeedleFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDFStems(on root: SCNNode) {
        if root.childNode(withName: "htKDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDFBees(on root: SCNNode) {
        if root.childNode(withName: "htKDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDFDew(on root: SCNNode) {
        if root.childNode(withName: "htKDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDFStone(on root: SCNNode) {
        if root.childNode(withName: "htKDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDFBase(on root: SCNNode) {
        if root.childNode(withName: "htKDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
