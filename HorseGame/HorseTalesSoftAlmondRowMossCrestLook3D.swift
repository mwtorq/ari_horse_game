import SceneKit
import UIKit

/// Soft HT SoftAlmondRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlmondRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALFBlooms(on: root)
        addALFStems(on: root)
        addALFLeaves(on: root)
        addALFBees(on: root)
        addALFDew(on: root)
        addALFGrass(on: root)
        addALFButterfly(on: root)
        addALFStone(on: root)
        addALFSoil(on: root)
        addALFCloth(on: root)
        addALFBase(on: root)
        addALFShadow(on: root)
        polishSoftAlmondRowMossCrestMaterials(on: root)
    }

    private static func addALFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlmondRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALFStems(on root: SCNNode) {
        if root.childNode(withName: "htALFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlmondRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlmondRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALFBees(on root: SCNNode) {
        if root.childNode(withName: "htALFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlmondRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALFDew(on root: SCNNode) {
        if root.childNode(withName: "htALFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlmondRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALFGrass(on root: SCNNode) {
        if root.childNode(withName: "htALFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlmondRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlmondRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALFStone(on root: SCNNode) {
        if root.childNode(withName: "htALFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlmondRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALFSoil(on root: SCNNode) {
        if root.childNode(withName: "htALFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlmondRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALFCloth(on root: SCNNode) {
        if root.childNode(withName: "htALFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlmondRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALFBase(on root: SCNNode) {
        if root.childNode(withName: "htALFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlmondRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALFShadow(on root: SCNNode) {
        if root.childNode(withName: "htALFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlmondRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlmondRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
