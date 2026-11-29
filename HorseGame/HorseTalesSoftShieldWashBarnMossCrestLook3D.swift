import SceneKit
import UIKit

/// Soft HT SoftShieldWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPKBlooms(on: root)
        addJPKStems(on: root)
        addJPKLeaves(on: root)
        addJPKBees(on: root)
        addJPKDew(on: root)
        addJPKGrass(on: root)
        addJPKButterfly(on: root)
        addJPKStone(on: root)
        addJPKSoil(on: root)
        addJPKCloth(on: root)
        addJPKBase(on: root)
        addJPKShadow(on: root)
        polishSoftShieldWashBarnMossCrestMaterials(on: root)
    }

    private static func addJPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPKStems(on root: SCNNode) {
        if root.childNode(withName: "htJPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPKBees(on root: SCNNode) {
        if root.childNode(withName: "htJPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPKDew(on root: SCNNode) {
        if root.childNode(withName: "htJPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPKStone(on root: SCNNode) {
        if root.childNode(withName: "htJPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPKBase(on root: SCNNode) {
        if root.childNode(withName: "htJPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
