import SceneKit
import UIKit

/// Soft HT SoftHeparinTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeparinTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLFBlooms(on: root)
        addCLFStems(on: root)
        addCLFLeaves(on: root)
        addCLFBees(on: root)
        addCLFDew(on: root)
        addCLFGrass(on: root)
        addCLFButterfly(on: root)
        addCLFStone(on: root)
        addCLFSoil(on: root)
        addCLFCloth(on: root)
        addCLFBase(on: root)
        addCLFShadow(on: root)
        polishSoftHeparinTubeMossCrestMaterials(on: root)
    }

    private static func addCLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeparinTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLFStems(on root: SCNNode) {
        if root.childNode(withName: "htCLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeparinTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeparinTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLFBees(on root: SCNNode) {
        if root.childNode(withName: "htCLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeparinTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLFDew(on root: SCNNode) {
        if root.childNode(withName: "htCLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeparinTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeparinTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeparinTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLFStone(on root: SCNNode) {
        if root.childNode(withName: "htCLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeparinTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeparinTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeparinTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLFBase(on root: SCNNode) {
        if root.childNode(withName: "htCLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeparinTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeparinTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeparinTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
