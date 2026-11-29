import SceneKit
import UIKit

/// Soft HT SoftManeAndTailBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeAndTailBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGCBlooms(on: root)
        addFGCStems(on: root)
        addFGCLeaves(on: root)
        addFGCBees(on: root)
        addFGCDew(on: root)
        addFGCGrass(on: root)
        addFGCButterfly(on: root)
        addFGCStone(on: root)
        addFGCSoil(on: root)
        addFGCCloth(on: root)
        addFGCBase(on: root)
        addFGCShadow(on: root)
        polishSoftManeAndTailBarnMossCrestMaterials(on: root)
    }

    private static func addFGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeAndTailBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGCStems(on root: SCNNode) {
        if root.childNode(withName: "htFGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeAndTailBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeAndTailBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGCBees(on root: SCNNode) {
        if root.childNode(withName: "htFGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeAndTailBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGCDew(on root: SCNNode) {
        if root.childNode(withName: "htFGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeAndTailBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeAndTailBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeAndTailBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGCStone(on root: SCNNode) {
        if root.childNode(withName: "htFGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeAndTailBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManeAndTailBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManeAndTailBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGCBase(on root: SCNNode) {
        if root.childNode(withName: "htFGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManeAndTailBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManeAndTailBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeAndTailBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
