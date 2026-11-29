import SceneKit
import UIKit

/// Soft HT SoftInsulatorClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInsulatorClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOFBlooms(on: root)
        addCOFStems(on: root)
        addCOFLeaves(on: root)
        addCOFBees(on: root)
        addCOFDew(on: root)
        addCOFGrass(on: root)
        addCOFButterfly(on: root)
        addCOFStone(on: root)
        addCOFSoil(on: root)
        addCOFCloth(on: root)
        addCOFBase(on: root)
        addCOFShadow(on: root)
        polishSoftInsulatorClipMossCrestMaterials(on: root)
    }

    private static func addCOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInsulatorClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOFStems(on root: SCNNode) {
        if root.childNode(withName: "htCOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInsulatorClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInsulatorClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOFBees(on root: SCNNode) {
        if root.childNode(withName: "htCOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInsulatorClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOFDew(on root: SCNNode) {
        if root.childNode(withName: "htCOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInsulatorClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInsulatorClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInsulatorClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOFStone(on root: SCNNode) {
        if root.childNode(withName: "htCOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInsulatorClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInsulatorClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInsulatorClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOFBase(on root: SCNNode) {
        if root.childNode(withName: "htCOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInsulatorClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOFShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInsulatorClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInsulatorClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
