import SceneKit
import UIKit

/// Soft HT SoftFarrierCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNMBlooms(on: root)
        addHNMStems(on: root)
        addHNMLeaves(on: root)
        addHNMBees(on: root)
        addHNMDew(on: root)
        addHNMGrass(on: root)
        addHNMButterfly(on: root)
        addHNMStone(on: root)
        addHNMSoil(on: root)
        addHNMCloth(on: root)
        addHNMBase(on: root)
        addHNMShadow(on: root)
        polishSoftFarrierCartMossCrestMaterials(on: root)
    }

    private static func addHNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNMStems(on root: SCNNode) {
        if root.childNode(withName: "htHNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNMBees(on root: SCNNode) {
        if root.childNode(withName: "htHNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNMDew(on root: SCNNode) {
        if root.childNode(withName: "htHNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNMStone(on root: SCNNode) {
        if root.childNode(withName: "htHNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNMBase(on root: SCNNode) {
        if root.childNode(withName: "htHNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
