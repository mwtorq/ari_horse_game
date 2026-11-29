import SceneKit
import UIKit

/// Soft HT SoftRollCoreBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollCoreBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTFBlooms(on: root)
        addJTFStems(on: root)
        addJTFLeaves(on: root)
        addJTFBees(on: root)
        addJTFDew(on: root)
        addJTFGrass(on: root)
        addJTFButterfly(on: root)
        addJTFStone(on: root)
        addJTFSoil(on: root)
        addJTFCloth(on: root)
        addJTFBase(on: root)
        addJTFShadow(on: root)
        polishSoftRollCoreBarnMossCrestMaterials(on: root)
    }

    private static func addJTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollCoreBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTFStems(on root: SCNNode) {
        if root.childNode(withName: "htJTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollCoreBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollCoreBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTFBees(on root: SCNNode) {
        if root.childNode(withName: "htJTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollCoreBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTFDew(on root: SCNNode) {
        if root.childNode(withName: "htJTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollCoreBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollCoreBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollCoreBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTFStone(on root: SCNNode) {
        if root.childNode(withName: "htJTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollCoreBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollCoreBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollCoreBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTFBase(on root: SCNNode) {
        if root.childNode(withName: "htJTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollCoreBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollCoreBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollCoreBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
