import SceneKit
import UIKit

/// Soft HT SoftPaverBaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaverBaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOFBlooms(on: root)
        addDOFStems(on: root)
        addDOFLeaves(on: root)
        addDOFBees(on: root)
        addDOFDew(on: root)
        addDOFGrass(on: root)
        addDOFButterfly(on: root)
        addDOFStone(on: root)
        addDOFSoil(on: root)
        addDOFCloth(on: root)
        addDOFBase(on: root)
        addDOFShadow(on: root)
        polishSoftPaverBaseMossCrestMaterials(on: root)
    }

    private static func addDOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaverBaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOFStems(on root: SCNNode) {
        if root.childNode(withName: "htDOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaverBaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaverBaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOFBees(on root: SCNNode) {
        if root.childNode(withName: "htDOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaverBaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOFDew(on root: SCNNode) {
        if root.childNode(withName: "htDOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaverBaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaverBaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaverBaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOFStone(on root: SCNNode) {
        if root.childNode(withName: "htDOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaverBaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPaverBaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPaverBaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOFBase(on root: SCNNode) {
        if root.childNode(withName: "htDOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPaverBaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPaverBaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaverBaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
