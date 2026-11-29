import SceneKit
import UIKit

/// Soft HT SoftFarrierBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNFBlooms(on: root)
        addHNFStems(on: root)
        addHNFLeaves(on: root)
        addHNFBees(on: root)
        addHNFDew(on: root)
        addHNFGrass(on: root)
        addHNFButterfly(on: root)
        addHNFStone(on: root)
        addHNFSoil(on: root)
        addHNFCloth(on: root)
        addHNFBase(on: root)
        addHNFShadow(on: root)
        polishSoftFarrierBrushMossCrestMaterials(on: root)
    }

    private static func addHNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNFStems(on root: SCNNode) {
        if root.childNode(withName: "htHNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNFBees(on root: SCNNode) {
        if root.childNode(withName: "htHNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNFDew(on root: SCNNode) {
        if root.childNode(withName: "htHNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNFStone(on root: SCNNode) {
        if root.childNode(withName: "htHNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNFBase(on root: SCNNode) {
        if root.childNode(withName: "htHNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
