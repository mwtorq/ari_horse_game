import SceneKit
import UIKit

/// Soft HT SoftFlagClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXFBlooms(on: root)
        addIXFStems(on: root)
        addIXFLeaves(on: root)
        addIXFBees(on: root)
        addIXFDew(on: root)
        addIXFGrass(on: root)
        addIXFButterfly(on: root)
        addIXFStone(on: root)
        addIXFSoil(on: root)
        addIXFCloth(on: root)
        addIXFBase(on: root)
        addIXFShadow(on: root)
        polishSoftFlagClipBarnMossCrestMaterials(on: root)
    }

    private static func addIXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXFStems(on root: SCNNode) {
        if root.childNode(withName: "htIXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXFBees(on root: SCNNode) {
        if root.childNode(withName: "htIXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXFDew(on root: SCNNode) {
        if root.childNode(withName: "htIXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXFStone(on root: SCNNode) {
        if root.childNode(withName: "htIXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXFBase(on root: SCNNode) {
        if root.childNode(withName: "htIXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
