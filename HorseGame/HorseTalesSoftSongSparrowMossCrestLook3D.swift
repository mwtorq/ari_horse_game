import SceneKit
import UIKit

/// Soft HT SoftSongSparrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSongSparrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHRBlooms(on: root)
        addBHRStems(on: root)
        addBHRLeaves(on: root)
        addBHRBees(on: root)
        addBHRDew(on: root)
        addBHRGrass(on: root)
        addBHRButterfly(on: root)
        addBHRStone(on: root)
        addBHRSoil(on: root)
        addBHRCloth(on: root)
        addBHRBase(on: root)
        addBHRShadow(on: root)
        polishSoftSongSparrowMossCrestMaterials(on: root)
    }

    private static func addBHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSongSparrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHRStems(on root: SCNNode) {
        if root.childNode(withName: "htBHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSongSparrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSongSparrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHRBees(on root: SCNNode) {
        if root.childNode(withName: "htBHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSongSparrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHRDew(on root: SCNNode) {
        if root.childNode(withName: "htBHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSongSparrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSongSparrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSongSparrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHRStone(on root: SCNNode) {
        if root.childNode(withName: "htBHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSongSparrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongSparrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongSparrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHRBase(on root: SCNNode) {
        if root.childNode(withName: "htBHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongSparrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongSparrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSongSparrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
