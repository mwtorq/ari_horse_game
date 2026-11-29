import SceneKit
import UIKit

/// Soft HT SoftSwallowNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwallowNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOtaBlooms(on: root)
        addOtaStems(on: root)
        addOtaLeaves(on: root)
        addOtaBees(on: root)
        addOtaDew(on: root)
        addOtaGrass(on: root)
        addOtaButterfly(on: root)
        addOtaStone(on: root)
        addOtaSoil(on: root)
        addOtaCloth(on: root)
        addOtaBase(on: root)
        addOtaShadow(on: root)
        polishSoftSwallowNestMossCrestMaterials(on: root)
    }

    private static func addOtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwallowNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtaStems(on root: SCNNode) {
        if root.childNode(withName: "htOtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwallowNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwallowNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOtaBees(on root: SCNNode) {
        if root.childNode(withName: "htOtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwallowNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtaDew(on root: SCNNode) {
        if root.childNode(withName: "htOtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwallowNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htOtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwallowNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwallowNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtaStone(on root: SCNNode) {
        if root.childNode(withName: "htOtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwallowNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htOtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwallowNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htOtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwallowNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtaBase(on root: SCNNode) {
        if root.childNode(withName: "htOtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwallowNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htOtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwallowNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwallowNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
