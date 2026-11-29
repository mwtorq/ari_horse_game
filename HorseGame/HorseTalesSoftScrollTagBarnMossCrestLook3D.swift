import SceneKit
import UIKit

/// Soft HT SoftScrollTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIYBlooms(on: root)
        addJIYStems(on: root)
        addJIYLeaves(on: root)
        addJIYBees(on: root)
        addJIYDew(on: root)
        addJIYGrass(on: root)
        addJIYButterfly(on: root)
        addJIYStone(on: root)
        addJIYSoil(on: root)
        addJIYCloth(on: root)
        addJIYBase(on: root)
        addJIYShadow(on: root)
        polishSoftScrollTagBarnMossCrestMaterials(on: root)
    }

    private static func addJIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIYStems(on root: SCNNode) {
        if root.childNode(withName: "htJIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIYBees(on root: SCNNode) {
        if root.childNode(withName: "htJIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIYDew(on root: SCNNode) {
        if root.childNode(withName: "htJIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIYStone(on root: SCNNode) {
        if root.childNode(withName: "htJIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIYBase(on root: SCNNode) {
        if root.childNode(withName: "htJIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
