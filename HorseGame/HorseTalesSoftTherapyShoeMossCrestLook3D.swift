import SceneKit
import UIKit

/// Soft HT SoftTherapyShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTherapyShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGFBlooms(on: root)
        addCGFStems(on: root)
        addCGFLeaves(on: root)
        addCGFBees(on: root)
        addCGFDew(on: root)
        addCGFGrass(on: root)
        addCGFButterfly(on: root)
        addCGFStone(on: root)
        addCGFSoil(on: root)
        addCGFCloth(on: root)
        addCGFBase(on: root)
        addCGFShadow(on: root)
        polishSoftTherapyShoeMossCrestMaterials(on: root)
    }

    private static func addCGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTherapyShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGFStems(on root: SCNNode) {
        if root.childNode(withName: "htCGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTherapyShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTherapyShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGFBees(on root: SCNNode) {
        if root.childNode(withName: "htCGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTherapyShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGFDew(on root: SCNNode) {
        if root.childNode(withName: "htCGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTherapyShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTherapyShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTherapyShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGFStone(on root: SCNNode) {
        if root.childNode(withName: "htCGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTherapyShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTherapyShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTherapyShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGFBase(on root: SCNNode) {
        if root.childNode(withName: "htCGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTherapyShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTherapyShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTherapyShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
