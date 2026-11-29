import SceneKit
import UIKit

/// Soft HT SoftCorePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYKBlooms(on: root)
        addJYKStems(on: root)
        addJYKLeaves(on: root)
        addJYKBees(on: root)
        addJYKDew(on: root)
        addJYKGrass(on: root)
        addJYKButterfly(on: root)
        addJYKStone(on: root)
        addJYKSoil(on: root)
        addJYKCloth(on: root)
        addJYKBase(on: root)
        addJYKShadow(on: root)
        polishSoftCorePinBarnMossCrestMaterials(on: root)
    }

    private static func addJYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYKStems(on root: SCNNode) {
        if root.childNode(withName: "htJYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYKBees(on root: SCNNode) {
        if root.childNode(withName: "htJYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYKDew(on root: SCNNode) {
        if root.childNode(withName: "htJYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYKStone(on root: SCNNode) {
        if root.childNode(withName: "htJYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYKBase(on root: SCNNode) {
        if root.childNode(withName: "htJYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
