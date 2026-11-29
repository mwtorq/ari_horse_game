import SceneKit
import UIKit

/// Soft HT SoftSashFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITKBlooms(on: root)
        addITKStems(on: root)
        addITKLeaves(on: root)
        addITKBees(on: root)
        addITKDew(on: root)
        addITKGrass(on: root)
        addITKButterfly(on: root)
        addITKStone(on: root)
        addITKSoil(on: root)
        addITKCloth(on: root)
        addITKBase(on: root)
        addITKShadow(on: root)
        polishSoftSashFoldBarnMossCrestMaterials(on: root)
    }

    private static func addITKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITKStems(on root: SCNNode) {
        if root.childNode(withName: "htITKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITKBees(on root: SCNNode) {
        if root.childNode(withName: "htITKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITKDew(on root: SCNNode) {
        if root.childNode(withName: "htITKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITKGrass(on root: SCNNode) {
        if root.childNode(withName: "htITKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITKStone(on root: SCNNode) {
        if root.childNode(withName: "htITKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITKSoil(on root: SCNNode) {
        if root.childNode(withName: "htITKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITKCloth(on root: SCNNode) {
        if root.childNode(withName: "htITKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITKBase(on root: SCNNode) {
        if root.childNode(withName: "htITKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITKShadow(on root: SCNNode) {
        if root.childNode(withName: "htITKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
