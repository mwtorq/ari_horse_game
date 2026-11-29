import SceneKit
import UIKit

/// Soft HT SoftLadderLockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadderLockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPFBlooms(on: root)
        addCPFStems(on: root)
        addCPFLeaves(on: root)
        addCPFBees(on: root)
        addCPFDew(on: root)
        addCPFGrass(on: root)
        addCPFButterfly(on: root)
        addCPFStone(on: root)
        addCPFSoil(on: root)
        addCPFCloth(on: root)
        addCPFBase(on: root)
        addCPFShadow(on: root)
        polishSoftLadderLockMossCrestMaterials(on: root)
    }

    private static func addCPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadderLockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPFStems(on root: SCNNode) {
        if root.childNode(withName: "htCPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadderLockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadderLockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPFBees(on root: SCNNode) {
        if root.childNode(withName: "htCPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadderLockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPFDew(on root: SCNNode) {
        if root.childNode(withName: "htCPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadderLockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadderLockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadderLockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPFStone(on root: SCNNode) {
        if root.childNode(withName: "htCPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadderLockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPFBase(on root: SCNNode) {
        if root.childNode(withName: "htCPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadderLockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
