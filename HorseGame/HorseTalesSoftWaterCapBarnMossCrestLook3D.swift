import SceneKit
import UIKit

/// Soft HT SoftWaterCapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterCapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXFBlooms(on: root)
        addGXFStems(on: root)
        addGXFLeaves(on: root)
        addGXFBees(on: root)
        addGXFDew(on: root)
        addGXFGrass(on: root)
        addGXFButterfly(on: root)
        addGXFStone(on: root)
        addGXFSoil(on: root)
        addGXFCloth(on: root)
        addGXFBase(on: root)
        addGXFShadow(on: root)
        polishSoftWaterCapBarnMossCrestMaterials(on: root)
    }

    private static func addGXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterCapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXFStems(on root: SCNNode) {
        if root.childNode(withName: "htGXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterCapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterCapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXFBees(on root: SCNNode) {
        if root.childNode(withName: "htGXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterCapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXFDew(on root: SCNNode) {
        if root.childNode(withName: "htGXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterCapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterCapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterCapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXFStone(on root: SCNNode) {
        if root.childNode(withName: "htGXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterCapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterCapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterCapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXFBase(on root: SCNNode) {
        if root.childNode(withName: "htGXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterCapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterCapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterCapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
