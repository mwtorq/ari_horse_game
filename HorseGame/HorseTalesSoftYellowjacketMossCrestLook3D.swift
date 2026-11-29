import SceneKit
import UIKit

/// Soft HT SoftYellowjacketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowjacketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHhwBlooms(on: root)
        addHhwStems(on: root)
        addHhwLeaves(on: root)
        addHhwBees(on: root)
        addHhwDew(on: root)
        addHhwGrass(on: root)
        addHhwButterfly(on: root)
        addHhwStone(on: root)
        addHhwSoil(on: root)
        addHhwCloth(on: root)
        addHhwBase(on: root)
        addHhwShadow(on: root)
        polishSoftYellowjacketMossCrestMaterials(on: root)
    }

    private static func addHhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowjacketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhwStems(on root: SCNNode) {
        if root.childNode(withName: "htHhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowjacketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowjacketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHhwBees(on root: SCNNode) {
        if root.childNode(withName: "htHhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowjacketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhwDew(on root: SCNNode) {
        if root.childNode(withName: "htHhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowjacketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowjacketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowjacketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhwStone(on root: SCNNode) {
        if root.childNode(withName: "htHhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowjacketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowjacketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowjacketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhwBase(on root: SCNNode) {
        if root.childNode(withName: "htHhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowjacketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowjacketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowjacketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
