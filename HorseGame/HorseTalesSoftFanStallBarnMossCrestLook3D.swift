import SceneKit
import UIKit

/// Soft HT SoftFanStallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFanStallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFROBlooms(on: root)
        addFROStems(on: root)
        addFROLeaves(on: root)
        addFROBees(on: root)
        addFRODew(on: root)
        addFROGrass(on: root)
        addFROButterfly(on: root)
        addFROStone(on: root)
        addFROSoil(on: root)
        addFROCloth(on: root)
        addFROBase(on: root)
        addFROShadow(on: root)
        polishSoftFanStallBarnMossCrestMaterials(on: root)
    }

    private static func addFROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFanStallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFROStems(on root: SCNNode) {
        if root.childNode(withName: "htFROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFanStallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFanStallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFROBees(on root: SCNNode) {
        if root.childNode(withName: "htFROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFanStallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRODew(on root: SCNNode) {
        if root.childNode(withName: "htFRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFanStallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFROGrass(on root: SCNNode) {
        if root.childNode(withName: "htFROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFanStallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFanStallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFROStone(on root: SCNNode) {
        if root.childNode(withName: "htFROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFanStallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFROSoil(on root: SCNNode) {
        if root.childNode(withName: "htFROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanStallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFROCloth(on root: SCNNode) {
        if root.childNode(withName: "htFROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanStallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFROBase(on root: SCNNode) {
        if root.childNode(withName: "htFROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanStallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFROShadow(on root: SCNNode) {
        if root.childNode(withName: "htFROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFROShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanStallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFanStallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
