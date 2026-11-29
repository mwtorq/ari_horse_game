import SceneKit
import UIKit

/// Soft HT SoftColdChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBPBlooms(on: root)
        addDBPStems(on: root)
        addDBPLeaves(on: root)
        addDBPBees(on: root)
        addDBPDew(on: root)
        addDBPGrass(on: root)
        addDBPButterfly(on: root)
        addDBPStone(on: root)
        addDBPSoil(on: root)
        addDBPCloth(on: root)
        addDBPBase(on: root)
        addDBPShadow(on: root)
        polishSoftColdChiselMossCrestMaterials(on: root)
    }

    private static func addDBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBPStems(on root: SCNNode) {
        if root.childNode(withName: "htDBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBPBees(on root: SCNNode) {
        if root.childNode(withName: "htDBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBPDew(on root: SCNNode) {
        if root.childNode(withName: "htDBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBPStone(on root: SCNNode) {
        if root.childNode(withName: "htDBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColdChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColdChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBPBase(on root: SCNNode) {
        if root.childNode(withName: "htDBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColdChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColdChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
