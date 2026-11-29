import SceneKit
import UIKit

/// Soft HT SoftBadgeWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMYBlooms(on: root)
        addJMYStems(on: root)
        addJMYLeaves(on: root)
        addJMYBees(on: root)
        addJMYDew(on: root)
        addJMYGrass(on: root)
        addJMYButterfly(on: root)
        addJMYStone(on: root)
        addJMYSoil(on: root)
        addJMYCloth(on: root)
        addJMYBase(on: root)
        addJMYShadow(on: root)
        polishSoftBadgeWashBarnMossCrestMaterials(on: root)
    }

    private static func addJMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMYStems(on root: SCNNode) {
        if root.childNode(withName: "htJMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMYBees(on root: SCNNode) {
        if root.childNode(withName: "htJMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMYDew(on root: SCNNode) {
        if root.childNode(withName: "htJMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMYStone(on root: SCNNode) {
        if root.childNode(withName: "htJMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMYBase(on root: SCNNode) {
        if root.childNode(withName: "htJMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
