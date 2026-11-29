import SceneKit
import UIKit

/// Soft HT SoftInkTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLKBlooms(on: root)
        addJLKStems(on: root)
        addJLKLeaves(on: root)
        addJLKBees(on: root)
        addJLKDew(on: root)
        addJLKGrass(on: root)
        addJLKButterfly(on: root)
        addJLKStone(on: root)
        addJLKSoil(on: root)
        addJLKCloth(on: root)
        addJLKBase(on: root)
        addJLKShadow(on: root)
        polishSoftInkTagBarnMossCrestMaterials(on: root)
    }

    private static func addJLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLKStems(on root: SCNNode) {
        if root.childNode(withName: "htJLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLKBees(on root: SCNNode) {
        if root.childNode(withName: "htJLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLKDew(on root: SCNNode) {
        if root.childNode(withName: "htJLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLKStone(on root: SCNNode) {
        if root.childNode(withName: "htJLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLKBase(on root: SCNNode) {
        if root.childNode(withName: "htJLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
