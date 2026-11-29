import SceneKit
import UIKit

/// Soft HT SoftSilkyAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilkyAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSykBlooms(on: root)
        addSykStems(on: root)
        addSykLeaves(on: root)
        addSykBees(on: root)
        addSykDew(on: root)
        addSykGrass(on: root)
        addSykButterfly(on: root)
        addSykStone(on: root)
        addSykSoil(on: root)
        addSykCloth(on: root)
        addSykBase(on: root)
        addSykShadow(on: root)
        polishSoftSilkyAsterCrestMaterials(on: root)
    }

    private static func addSykBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSykBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilkyAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSykStems(on root: SCNNode) {
        if root.childNode(withName: "htSykStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilkyAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSykLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSykLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilkyAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSykBees(on root: SCNNode) {
        if root.childNode(withName: "htSykBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilkyAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSykDew(on root: SCNNode) {
        if root.childNode(withName: "htSykDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilkyAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSykGrass(on root: SCNNode) {
        if root.childNode(withName: "htSykGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilkyAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSykButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSykButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilkyAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSykStone(on root: SCNNode) {
        if root.childNode(withName: "htSykStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilkyAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSykSoil(on root: SCNNode) {
        if root.childNode(withName: "htSykSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilkyAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSykCloth(on root: SCNNode) {
        if root.childNode(withName: "htSykCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilkyAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSykBase(on root: SCNNode) {
        if root.childNode(withName: "htSykBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilkyAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSykShadow(on root: SCNNode) {
        if root.childNode(withName: "htSykShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSykShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilkyAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilkyAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
