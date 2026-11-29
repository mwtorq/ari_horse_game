import SceneKit
import UIKit

/// Soft HT SoftTrailerLoadAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerLoadAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUNBlooms(on: root)
        addFUNStems(on: root)
        addFUNLeaves(on: root)
        addFUNBees(on: root)
        addFUNDew(on: root)
        addFUNGrass(on: root)
        addFUNButterfly(on: root)
        addFUNStone(on: root)
        addFUNSoil(on: root)
        addFUNCloth(on: root)
        addFUNBase(on: root)
        addFUNShadow(on: root)
        polishSoftTrailerLoadAidMossCrestMaterials(on: root)
    }

    private static func addFUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerLoadAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUNStems(on root: SCNNode) {
        if root.childNode(withName: "htFUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerLoadAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerLoadAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUNBees(on root: SCNNode) {
        if root.childNode(withName: "htFUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerLoadAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUNDew(on root: SCNNode) {
        if root.childNode(withName: "htFUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerLoadAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerLoadAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerLoadAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUNStone(on root: SCNNode) {
        if root.childNode(withName: "htFUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerLoadAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerLoadAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerLoadAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUNBase(on root: SCNNode) {
        if root.childNode(withName: "htFUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerLoadAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerLoadAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerLoadAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
