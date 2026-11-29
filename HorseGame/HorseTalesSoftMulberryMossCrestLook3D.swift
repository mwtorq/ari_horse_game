import SceneKit
import UIKit

/// Soft HT SoftMulberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNowBlooms(on: root)
        addNowStems(on: root)
        addNowLeaves(on: root)
        addNowBees(on: root)
        addNowDew(on: root)
        addNowGrass(on: root)
        addNowButterfly(on: root)
        addNowStone(on: root)
        addNowSoil(on: root)
        addNowCloth(on: root)
        addNowBase(on: root)
        addNowShadow(on: root)
        polishSoftMulberryMossCrestMaterials(on: root)
    }

    private static func addNowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNowStems(on root: SCNNode) {
        if root.childNode(withName: "htNowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNowBees(on root: SCNNode) {
        if root.childNode(withName: "htNowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNowDew(on root: SCNNode) {
        if root.childNode(withName: "htNowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNowGrass(on root: SCNNode) {
        if root.childNode(withName: "htNowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNowStone(on root: SCNNode) {
        if root.childNode(withName: "htNowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNowSoil(on root: SCNNode) {
        if root.childNode(withName: "htNowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNowCloth(on root: SCNNode) {
        if root.childNode(withName: "htNowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNowBase(on root: SCNNode) {
        if root.childNode(withName: "htNowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNowShadow(on root: SCNNode) {
        if root.childNode(withName: "htNowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNowShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
