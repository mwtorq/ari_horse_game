import SceneKit
import UIKit

/// Soft HT SoftCarvingChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarvingChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBXBlooms(on: root)
        addDBXStems(on: root)
        addDBXLeaves(on: root)
        addDBXBees(on: root)
        addDBXDew(on: root)
        addDBXGrass(on: root)
        addDBXButterfly(on: root)
        addDBXStone(on: root)
        addDBXSoil(on: root)
        addDBXCloth(on: root)
        addDBXBase(on: root)
        addDBXShadow(on: root)
        polishSoftCarvingChiselMossCrestMaterials(on: root)
    }

    private static func addDBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarvingChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBXStems(on root: SCNNode) {
        if root.childNode(withName: "htDBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarvingChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarvingChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBXBees(on root: SCNNode) {
        if root.childNode(withName: "htDBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarvingChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBXDew(on root: SCNNode) {
        if root.childNode(withName: "htDBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarvingChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarvingChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarvingChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBXStone(on root: SCNNode) {
        if root.childNode(withName: "htDBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarvingChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarvingChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarvingChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBXBase(on root: SCNNode) {
        if root.childNode(withName: "htDBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarvingChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarvingChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarvingChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
