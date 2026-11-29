import SceneKit
import UIKit

/// Soft HT SoftRightAngleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRightAngleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEFBlooms(on: root)
        addDEFStems(on: root)
        addDEFLeaves(on: root)
        addDEFBees(on: root)
        addDEFDew(on: root)
        addDEFGrass(on: root)
        addDEFButterfly(on: root)
        addDEFStone(on: root)
        addDEFSoil(on: root)
        addDEFCloth(on: root)
        addDEFBase(on: root)
        addDEFShadow(on: root)
        polishSoftRightAngleMossCrestMaterials(on: root)
    }

    private static func addDEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRightAngleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEFStems(on root: SCNNode) {
        if root.childNode(withName: "htDEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRightAngleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRightAngleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEFBees(on root: SCNNode) {
        if root.childNode(withName: "htDEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRightAngleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEFDew(on root: SCNNode) {
        if root.childNode(withName: "htDEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRightAngleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRightAngleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRightAngleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEFStone(on root: SCNNode) {
        if root.childNode(withName: "htDEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRightAngleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRightAngleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRightAngleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEFBase(on root: SCNNode) {
        if root.childNode(withName: "htDEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRightAngleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRightAngleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRightAngleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
