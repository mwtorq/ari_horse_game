import SceneKit
import UIKit

/// Soft HT SoftSashPurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashPurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISSBlooms(on: root)
        addISSStems(on: root)
        addISSLeaves(on: root)
        addISSBees(on: root)
        addISSDew(on: root)
        addISSGrass(on: root)
        addISSButterfly(on: root)
        addISSStone(on: root)
        addISSSoil(on: root)
        addISSCloth(on: root)
        addISSBase(on: root)
        addISSShadow(on: root)
        polishSoftSashPurpleMossCrestMaterials(on: root)
    }

    private static func addISSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashPurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISSStems(on root: SCNNode) {
        if root.childNode(withName: "htISSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashPurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashPurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISSBees(on root: SCNNode) {
        if root.childNode(withName: "htISSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashPurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISSDew(on root: SCNNode) {
        if root.childNode(withName: "htISSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashPurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISSGrass(on root: SCNNode) {
        if root.childNode(withName: "htISSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashPurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashPurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISSStone(on root: SCNNode) {
        if root.childNode(withName: "htISSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashPurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISSSoil(on root: SCNNode) {
        if root.childNode(withName: "htISSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashPurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISSCloth(on root: SCNNode) {
        if root.childNode(withName: "htISSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashPurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISSBase(on root: SCNNode) {
        if root.childNode(withName: "htISSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashPurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISSShadow(on root: SCNNode) {
        if root.childNode(withName: "htISSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashPurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashPurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
