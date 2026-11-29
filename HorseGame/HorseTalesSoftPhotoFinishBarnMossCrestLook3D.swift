import SceneKit
import UIKit

/// Soft HT SoftPhotoFinishBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhotoFinishBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIXBlooms(on: root)
        addGIXStems(on: root)
        addGIXLeaves(on: root)
        addGIXBees(on: root)
        addGIXDew(on: root)
        addGIXGrass(on: root)
        addGIXButterfly(on: root)
        addGIXStone(on: root)
        addGIXSoil(on: root)
        addGIXCloth(on: root)
        addGIXBase(on: root)
        addGIXShadow(on: root)
        polishSoftPhotoFinishBarnMossCrestMaterials(on: root)
    }

    private static func addGIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhotoFinishBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIXStems(on root: SCNNode) {
        if root.childNode(withName: "htGIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhotoFinishBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhotoFinishBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIXBees(on root: SCNNode) {
        if root.childNode(withName: "htGIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhotoFinishBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIXDew(on root: SCNNode) {
        if root.childNode(withName: "htGIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhotoFinishBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhotoFinishBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhotoFinishBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIXStone(on root: SCNNode) {
        if root.childNode(withName: "htGIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhotoFinishBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPhotoFinishBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPhotoFinishBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIXBase(on root: SCNNode) {
        if root.childNode(withName: "htGIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPhotoFinishBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPhotoFinishBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhotoFinishBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
