import SceneKit
import UIKit

/// Soft HT SoftSashLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITNBlooms(on: root)
        addITNStems(on: root)
        addITNLeaves(on: root)
        addITNBees(on: root)
        addITNDew(on: root)
        addITNGrass(on: root)
        addITNButterfly(on: root)
        addITNStone(on: root)
        addITNSoil(on: root)
        addITNCloth(on: root)
        addITNBase(on: root)
        addITNShadow(on: root)
        polishSoftSashLoopBarnMossCrestMaterials(on: root)
    }

    private static func addITNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITNStems(on root: SCNNode) {
        if root.childNode(withName: "htITNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITNBees(on root: SCNNode) {
        if root.childNode(withName: "htITNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITNDew(on root: SCNNode) {
        if root.childNode(withName: "htITNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITNGrass(on root: SCNNode) {
        if root.childNode(withName: "htITNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITNStone(on root: SCNNode) {
        if root.childNode(withName: "htITNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITNSoil(on root: SCNNode) {
        if root.childNode(withName: "htITNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITNCloth(on root: SCNNode) {
        if root.childNode(withName: "htITNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITNBase(on root: SCNNode) {
        if root.childNode(withName: "htITNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITNShadow(on root: SCNNode) {
        if root.childNode(withName: "htITNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
