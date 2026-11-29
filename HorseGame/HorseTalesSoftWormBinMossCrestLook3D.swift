import SceneKit
import UIKit

/// Soft HT SoftWormBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDORBlooms(on: root)
        addDORStems(on: root)
        addDORLeaves(on: root)
        addDORBees(on: root)
        addDORDew(on: root)
        addDORGrass(on: root)
        addDORButterfly(on: root)
        addDORStone(on: root)
        addDORSoil(on: root)
        addDORCloth(on: root)
        addDORBase(on: root)
        addDORShadow(on: root)
        polishSoftWormBinMossCrestMaterials(on: root)
    }

    private static func addDORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDORStems(on root: SCNNode) {
        if root.childNode(withName: "htDORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDORBees(on root: SCNNode) {
        if root.childNode(withName: "htDORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDORDew(on root: SCNNode) {
        if root.childNode(withName: "htDORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDORGrass(on root: SCNNode) {
        if root.childNode(withName: "htDORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDORStone(on root: SCNNode) {
        if root.childNode(withName: "htDORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDORSoil(on root: SCNNode) {
        if root.childNode(withName: "htDORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWormBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDORCloth(on root: SCNNode) {
        if root.childNode(withName: "htDORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWormBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDORBase(on root: SCNNode) {
        if root.childNode(withName: "htDORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWormBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDORShadow(on root: SCNNode) {
        if root.childNode(withName: "htDORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDORShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWormBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
