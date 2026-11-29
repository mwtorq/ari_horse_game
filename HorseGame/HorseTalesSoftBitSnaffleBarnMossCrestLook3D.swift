import SceneKit
import UIKit

/// Soft HT SoftBitSnaffleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSnaffleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYUBlooms(on: root)
        addHYUStems(on: root)
        addHYULeaves(on: root)
        addHYUBees(on: root)
        addHYUDew(on: root)
        addHYUGrass(on: root)
        addHYUButterfly(on: root)
        addHYUStone(on: root)
        addHYUSoil(on: root)
        addHYUCloth(on: root)
        addHYUBase(on: root)
        addHYUShadow(on: root)
        polishSoftBitSnaffleBarnMossCrestMaterials(on: root)
    }

    private static func addHYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSnaffleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYUStems(on root: SCNNode) {
        if root.childNode(withName: "htHYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSnaffleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSnaffleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYUBees(on root: SCNNode) {
        if root.childNode(withName: "htHYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSnaffleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYUDew(on root: SCNNode) {
        if root.childNode(withName: "htHYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSnaffleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSnaffleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSnaffleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYUStone(on root: SCNNode) {
        if root.childNode(withName: "htHYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSnaffleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSnaffleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSnaffleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYUBase(on root: SCNNode) {
        if root.childNode(withName: "htHYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSnaffleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSnaffleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSnaffleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
