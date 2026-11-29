import SceneKit
import UIKit

/// Soft HT SoftParingChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParingChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBZBlooms(on: root)
        addDBZStems(on: root)
        addDBZLeaves(on: root)
        addDBZBees(on: root)
        addDBZDew(on: root)
        addDBZGrass(on: root)
        addDBZButterfly(on: root)
        addDBZStone(on: root)
        addDBZSoil(on: root)
        addDBZCloth(on: root)
        addDBZBase(on: root)
        addDBZShadow(on: root)
        polishSoftParingChiselMossCrestMaterials(on: root)
    }

    private static func addDBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softParingChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBZStems(on root: SCNNode) {
        if root.childNode(withName: "htDBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softParingChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softParingChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBZBees(on root: SCNNode) {
        if root.childNode(withName: "htDBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softParingChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBZDew(on root: SCNNode) {
        if root.childNode(withName: "htDBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softParingChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softParingChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softParingChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBZStone(on root: SCNNode) {
        if root.childNode(withName: "htDBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softParingChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softParingChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softParingChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBZBase(on root: SCNNode) {
        if root.childNode(withName: "htDBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softParingChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softParingChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParingChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
