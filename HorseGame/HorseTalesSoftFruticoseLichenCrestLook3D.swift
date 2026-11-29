import SceneKit
import UIKit

/// Soft HT SoftFruticoseLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFruticoseLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRewBlooms(on: root)
        addRewStems(on: root)
        addRewLeaves(on: root)
        addRewBees(on: root)
        addRewDew(on: root)
        addRewGrass(on: root)
        addRewButterfly(on: root)
        addRewStone(on: root)
        addRewSoil(on: root)
        addRewCloth(on: root)
        addRewBase(on: root)
        addRewShadow(on: root)
        polishSoftFruticoseLichenCrestMaterials(on: root)
    }

    private static func addRewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFruticoseLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRewStems(on root: SCNNode) {
        if root.childNode(withName: "htRewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFruticoseLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFruticoseLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRewBees(on root: SCNNode) {
        if root.childNode(withName: "htRewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFruticoseLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRewDew(on root: SCNNode) {
        if root.childNode(withName: "htRewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFruticoseLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRewGrass(on root: SCNNode) {
        if root.childNode(withName: "htRewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFruticoseLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFruticoseLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRewStone(on root: SCNNode) {
        if root.childNode(withName: "htRewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFruticoseLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRewSoil(on root: SCNNode) {
        if root.childNode(withName: "htRewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFruticoseLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRewCloth(on root: SCNNode) {
        if root.childNode(withName: "htRewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFruticoseLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRewBase(on root: SCNNode) {
        if root.childNode(withName: "htRewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFruticoseLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRewShadow(on root: SCNNode) {
        if root.childNode(withName: "htRewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRewShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFruticoseLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFruticoseLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
