import SceneKit
import UIKit

/// Soft HT SoftYarrowHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYrhBlooms(on: root)
        addYrhStems(on: root)
        addYrhLeaves(on: root)
        addYrhBees(on: root)
        addYrhDew(on: root)
        addYrhGrass(on: root)
        addYrhButterfly(on: root)
        addYrhStone(on: root)
        addYrhSoil(on: root)
        addYrhCloth(on: root)
        addYrhBase(on: root)
        addYrhShadow(on: root)
        polishSoftYarrowHerbCrestMaterials(on: root)
    }

    private static func addYrhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYrhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrhStems(on root: SCNNode) {
        if root.childNode(withName: "htYrhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYrhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYrhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYrhBees(on root: SCNNode) {
        if root.childNode(withName: "htYrhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrhDew(on root: SCNNode) {
        if root.childNode(withName: "htYrhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYrhGrass(on root: SCNNode) {
        if root.childNode(withName: "htYrhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYrhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYrhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrhStone(on root: SCNNode) {
        if root.childNode(withName: "htYrhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYrhSoil(on root: SCNNode) {
        if root.childNode(withName: "htYrhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrhCloth(on root: SCNNode) {
        if root.childNode(withName: "htYrhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrhBase(on root: SCNNode) {
        if root.childNode(withName: "htYrhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrhShadow(on root: SCNNode) {
        if root.childNode(withName: "htYrhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
