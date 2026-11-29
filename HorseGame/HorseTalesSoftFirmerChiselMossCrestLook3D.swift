import SceneKit
import UIKit

/// Soft HT SoftFirmerChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirmerChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCABlooms(on: root)
        addDCAStems(on: root)
        addDCALeaves(on: root)
        addDCABees(on: root)
        addDCADew(on: root)
        addDCAGrass(on: root)
        addDCAButterfly(on: root)
        addDCAStone(on: root)
        addDCASoil(on: root)
        addDCACloth(on: root)
        addDCABase(on: root)
        addDCAShadow(on: root)
        polishSoftFirmerChiselMossCrestMaterials(on: root)
    }

    private static func addDCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirmerChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCAStems(on root: SCNNode) {
        if root.childNode(withName: "htDCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirmerChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirmerChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCABees(on root: SCNNode) {
        if root.childNode(withName: "htDCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirmerChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCADew(on root: SCNNode) {
        if root.childNode(withName: "htDCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirmerChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirmerChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirmerChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCAStone(on root: SCNNode) {
        if root.childNode(withName: "htDCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirmerChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCASoil(on root: SCNNode) {
        if root.childNode(withName: "htDCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFirmerChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCACloth(on root: SCNNode) {
        if root.childNode(withName: "htDCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFirmerChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCABase(on root: SCNNode) {
        if root.childNode(withName: "htDCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFirmerChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFirmerChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirmerChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
