import SceneKit
import UIKit

/// Soft HT SoftSaddleLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPFBlooms(on: root)
        addHPFStems(on: root)
        addHPFLeaves(on: root)
        addHPFBees(on: root)
        addHPFDew(on: root)
        addHPFGrass(on: root)
        addHPFButterfly(on: root)
        addHPFStone(on: root)
        addHPFSoil(on: root)
        addHPFCloth(on: root)
        addHPFBase(on: root)
        addHPFShadow(on: root)
        polishSoftSaddleLeatherMossCrestMaterials(on: root)
    }

    private static func addHPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPFStems(on root: SCNNode) {
        if root.childNode(withName: "htHPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPFBees(on root: SCNNode) {
        if root.childNode(withName: "htHPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPFDew(on root: SCNNode) {
        if root.childNode(withName: "htHPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPFStone(on root: SCNNode) {
        if root.childNode(withName: "htHPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPFBase(on root: SCNNode) {
        if root.childNode(withName: "htHPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
