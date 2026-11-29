import SceneKit
import UIKit

/// Soft HT SoftFleckLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleckLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFleBlooms(on: root)
        addFleStems(on: root)
        addFleLeaves(on: root)
        addFleBees(on: root)
        addFleDew(on: root)
        addFleGrass(on: root)
        addFleButterfly(on: root)
        addFleStone(on: root)
        addFleSoil(on: root)
        addFleCloth(on: root)
        addFleBase(on: root)
        addFleShadow(on: root)
        polishSoftFleckLichenCrestMaterials(on: root)
    }

    private static func addFleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleckLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFleStems(on root: SCNNode) {
        if root.childNode(withName: "htFleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleckLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleckLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFleBees(on root: SCNNode) {
        if root.childNode(withName: "htFleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleckLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFleDew(on root: SCNNode) {
        if root.childNode(withName: "htFleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleckLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFleGrass(on root: SCNNode) {
        if root.childNode(withName: "htFleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleckLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleckLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFleStone(on root: SCNNode) {
        if root.childNode(withName: "htFleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleckLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFleSoil(on root: SCNNode) {
        if root.childNode(withName: "htFleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFleckLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFleCloth(on root: SCNNode) {
        if root.childNode(withName: "htFleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFleckLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFleBase(on root: SCNNode) {
        if root.childNode(withName: "htFleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFleckLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFleShadow(on root: SCNNode) {
        if root.childNode(withName: "htFleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFleShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFleckLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleckLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
