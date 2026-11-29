import SceneKit
import UIKit

/// Soft HT SoftRagBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRagBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECOBlooms(on: root)
        addECOStems(on: root)
        addECOLeaves(on: root)
        addECOBees(on: root)
        addECODew(on: root)
        addECOGrass(on: root)
        addECOButterfly(on: root)
        addECOStone(on: root)
        addECOSoil(on: root)
        addECOCloth(on: root)
        addECOBase(on: root)
        addECOShadow(on: root)
        polishSoftRagBinMossCrestMaterials(on: root)
    }

    private static func addECOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRagBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECOStems(on root: SCNNode) {
        if root.childNode(withName: "htECOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRagBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRagBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECOBees(on root: SCNNode) {
        if root.childNode(withName: "htECOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRagBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECODew(on root: SCNNode) {
        if root.childNode(withName: "htECODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRagBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECOGrass(on root: SCNNode) {
        if root.childNode(withName: "htECOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRagBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRagBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECOStone(on root: SCNNode) {
        if root.childNode(withName: "htECOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRagBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECOSoil(on root: SCNNode) {
        if root.childNode(withName: "htECOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRagBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECOCloth(on root: SCNNode) {
        if root.childNode(withName: "htECOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRagBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECOBase(on root: SCNNode) {
        if root.childNode(withName: "htECOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRagBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECOShadow(on root: SCNNode) {
        if root.childNode(withName: "htECOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRagBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRagBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
