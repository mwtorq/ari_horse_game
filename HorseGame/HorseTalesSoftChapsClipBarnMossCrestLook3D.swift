import SceneKit
import UIKit

/// Soft HT SoftChapsClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHFBlooms(on: root)
        addIHFStems(on: root)
        addIHFLeaves(on: root)
        addIHFBees(on: root)
        addIHFDew(on: root)
        addIHFGrass(on: root)
        addIHFButterfly(on: root)
        addIHFStone(on: root)
        addIHFSoil(on: root)
        addIHFCloth(on: root)
        addIHFBase(on: root)
        addIHFShadow(on: root)
        polishSoftChapsClipBarnMossCrestMaterials(on: root)
    }

    private static func addIHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHFStems(on root: SCNNode) {
        if root.childNode(withName: "htIHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHFBees(on root: SCNNode) {
        if root.childNode(withName: "htIHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHFDew(on root: SCNNode) {
        if root.childNode(withName: "htIHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHFStone(on root: SCNNode) {
        if root.childNode(withName: "htIHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHFBase(on root: SCNNode) {
        if root.childNode(withName: "htIHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
