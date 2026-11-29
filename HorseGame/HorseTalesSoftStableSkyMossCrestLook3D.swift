import SceneKit
import UIKit

/// Soft HT SoftStableSkyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSkyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQRBlooms(on: root)
        addGQRStems(on: root)
        addGQRLeaves(on: root)
        addGQRBees(on: root)
        addGQRDew(on: root)
        addGQRGrass(on: root)
        addGQRButterfly(on: root)
        addGQRStone(on: root)
        addGQRSoil(on: root)
        addGQRCloth(on: root)
        addGQRBase(on: root)
        addGQRShadow(on: root)
        polishSoftStableSkyMossCrestMaterials(on: root)
    }

    private static func addGQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSkyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQRStems(on root: SCNNode) {
        if root.childNode(withName: "htGQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSkyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSkyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQRBees(on root: SCNNode) {
        if root.childNode(withName: "htGQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSkyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQRDew(on root: SCNNode) {
        if root.childNode(withName: "htGQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSkyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSkyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSkyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQRStone(on root: SCNNode) {
        if root.childNode(withName: "htGQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSkyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableSkyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableSkyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQRBase(on root: SCNNode) {
        if root.childNode(withName: "htGQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableSkyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableSkyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSkyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
