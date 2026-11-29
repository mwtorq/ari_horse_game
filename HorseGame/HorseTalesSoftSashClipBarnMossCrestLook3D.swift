import SceneKit
import UIKit

/// Soft HT SoftSashClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITMBlooms(on: root)
        addITMStems(on: root)
        addITMLeaves(on: root)
        addITMBees(on: root)
        addITMDew(on: root)
        addITMGrass(on: root)
        addITMButterfly(on: root)
        addITMStone(on: root)
        addITMSoil(on: root)
        addITMCloth(on: root)
        addITMBase(on: root)
        addITMShadow(on: root)
        polishSoftSashClipBarnMossCrestMaterials(on: root)
    }

    private static func addITMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITMStems(on root: SCNNode) {
        if root.childNode(withName: "htITMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITMBees(on root: SCNNode) {
        if root.childNode(withName: "htITMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITMDew(on root: SCNNode) {
        if root.childNode(withName: "htITMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITMGrass(on root: SCNNode) {
        if root.childNode(withName: "htITMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITMStone(on root: SCNNode) {
        if root.childNode(withName: "htITMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITMSoil(on root: SCNNode) {
        if root.childNode(withName: "htITMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITMCloth(on root: SCNNode) {
        if root.childNode(withName: "htITMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITMBase(on root: SCNNode) {
        if root.childNode(withName: "htITMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITMShadow(on root: SCNNode) {
        if root.childNode(withName: "htITMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSashClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
