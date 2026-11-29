import SceneKit
import UIKit

/// Soft HT SoftGloveClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIESBlooms(on: root)
        addIESStems(on: root)
        addIESLeaves(on: root)
        addIESBees(on: root)
        addIESDew(on: root)
        addIESGrass(on: root)
        addIESButterfly(on: root)
        addIESStone(on: root)
        addIESSoil(on: root)
        addIESCloth(on: root)
        addIESBase(on: root)
        addIESShadow(on: root)
        polishSoftGloveClipBarnMossCrestMaterials(on: root)
    }

    private static func addIESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIESStems(on root: SCNNode) {
        if root.childNode(withName: "htIESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIESBees(on root: SCNNode) {
        if root.childNode(withName: "htIESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIESDew(on root: SCNNode) {
        if root.childNode(withName: "htIESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIESGrass(on root: SCNNode) {
        if root.childNode(withName: "htIESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIESStone(on root: SCNNode) {
        if root.childNode(withName: "htIESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIESSoil(on root: SCNNode) {
        if root.childNode(withName: "htIESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIESCloth(on root: SCNNode) {
        if root.childNode(withName: "htIESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIESBase(on root: SCNNode) {
        if root.childNode(withName: "htIESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIESShadow(on root: SCNNode) {
        if root.childNode(withName: "htIESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIESShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
