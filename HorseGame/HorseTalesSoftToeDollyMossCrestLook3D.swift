import SceneKit
import UIKit

/// Soft HT SoftToeDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUKBlooms(on: root)
        addEUKStems(on: root)
        addEUKLeaves(on: root)
        addEUKBees(on: root)
        addEUKDew(on: root)
        addEUKGrass(on: root)
        addEUKButterfly(on: root)
        addEUKStone(on: root)
        addEUKSoil(on: root)
        addEUKCloth(on: root)
        addEUKBase(on: root)
        addEUKShadow(on: root)
        polishSoftToeDollyMossCrestMaterials(on: root)
    }

    private static func addEUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUKStems(on root: SCNNode) {
        if root.childNode(withName: "htEUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUKBees(on root: SCNNode) {
        if root.childNode(withName: "htEUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUKDew(on root: SCNNode) {
        if root.childNode(withName: "htEUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUKStone(on root: SCNNode) {
        if root.childNode(withName: "htEUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToeDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToeDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUKBase(on root: SCNNode) {
        if root.childNode(withName: "htEUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToeDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToeDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
