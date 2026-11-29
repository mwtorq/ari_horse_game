import SceneKit
import UIKit

/// Soft HT SoftHalfRoundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfRoundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGVBlooms(on: root)
        addCGVStems(on: root)
        addCGVLeaves(on: root)
        addCGVBees(on: root)
        addCGVDew(on: root)
        addCGVGrass(on: root)
        addCGVButterfly(on: root)
        addCGVStone(on: root)
        addCGVSoil(on: root)
        addCGVCloth(on: root)
        addCGVBase(on: root)
        addCGVShadow(on: root)
        polishSoftHalfRoundMossCrestMaterials(on: root)
    }

    private static func addCGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfRoundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGVStems(on root: SCNNode) {
        if root.childNode(withName: "htCGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfRoundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfRoundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGVBees(on root: SCNNode) {
        if root.childNode(withName: "htCGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfRoundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGVDew(on root: SCNNode) {
        if root.childNode(withName: "htCGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfRoundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfRoundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfRoundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGVStone(on root: SCNNode) {
        if root.childNode(withName: "htCGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfRoundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfRoundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfRoundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGVBase(on root: SCNNode) {
        if root.childNode(withName: "htCGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfRoundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfRoundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfRoundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
