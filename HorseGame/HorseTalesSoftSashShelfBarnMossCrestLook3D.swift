import SceneKit
import UIKit

/// Soft HT SoftSashShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITCBlooms(on: root)
        addITCStems(on: root)
        addITCLeaves(on: root)
        addITCBees(on: root)
        addITCDew(on: root)
        addITCGrass(on: root)
        addITCButterfly(on: root)
        addITCStone(on: root)
        addITCSoil(on: root)
        addITCCloth(on: root)
        addITCBase(on: root)
        addITCShadow(on: root)
        polishSoftSashShelfBarnMossCrestMaterials(on: root)
    }

    private static func addITCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITCStems(on root: SCNNode) {
        if root.childNode(withName: "htITCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITCBees(on root: SCNNode) {
        if root.childNode(withName: "htITCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITCDew(on root: SCNNode) {
        if root.childNode(withName: "htITCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITCGrass(on root: SCNNode) {
        if root.childNode(withName: "htITCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITCStone(on root: SCNNode) {
        if root.childNode(withName: "htITCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITCSoil(on root: SCNNode) {
        if root.childNode(withName: "htITCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITCCloth(on root: SCNNode) {
        if root.childNode(withName: "htITCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITCBase(on root: SCNNode) {
        if root.childNode(withName: "htITCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITCShadow(on root: SCNNode) {
        if root.childNode(withName: "htITCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
